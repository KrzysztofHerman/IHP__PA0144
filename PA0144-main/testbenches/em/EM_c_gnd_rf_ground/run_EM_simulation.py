import os
import sys

sys.path.insert(0, os.path.abspath(os.path.join(os.path.dirname(__file__), "modules")))

import modules.util_stackup_reader as stackup_reader
import util_gds_reader as gds_reader
import util_meshlines
import util_simulation_setup as simulation_setup
import util_utilities as utilities

from pylab import *
from openEMS import openEMS

# Model comments
# Core of Giovanni PA transistor model, all ports excited for multiport data


# ======================== workflow settings ================================

# preview model/mesh only?
# postprocess existing data without re-running simulation?
preview_only = False
postprocess_only = False


# ===================== input files and path settings =======================

gds_filename = "c_gnd_rf_ground.gds"
XML_filename = "SG13G2.xml"

# preprocess GDSII for safe handling of cutouts/holes?
preprocess_gds = False

# merge polygons with distance less than xxx um, or set to 0 to disable via array merging
merge_polygon_size = 0.5

script_path = utilities.get_script_path(__file__)
model_basename = utilities.get_basename(__file__)
sim_path = utilities.create_sim_path(script_path, model_basename)
print("Simulation data directory: ", sim_path)


# ======================== simulation settings ================================

unit = 1e-6
margin = 100

fstart = 0
fstop = 350e9
numfreq = 401

refined_cellsize = 0.3

# choices for boundary xmin,xmax,ymin,ymax,zmin,zmax:
# 'PEC' : perfect electric conductor (default)
# 'PMC' : perfect magnetic conductor, useful for symmetries
# 'MUR' : simple MUR absorbing boundary conditions
# 'PML_8' : PML absorbing boundary conditions
Boundaries = ["PML_4", "PML_4", "PML_4", "PML_4", "PEC", "PML_4"]

cells_per_wavelength = 20
energy_limit = -50

# ports from GDSII data, polygon geometry from specified special layer
simulation_ports = simulation_setup.all_simulation_ports()
simulation_ports.add_port(
    simulation_setup.simulation_port(
        portnumber=1,
        voltage=1,
        port_Z0=50,
        source_layernum=201,
        from_layername="Metal3",
        to_layername="TopMetal2",
        direction="z",
    )
)
simulation_ports.add_port(
    simulation_setup.simulation_port(
        portnumber=2,
        voltage=1,
        port_Z0=50,
        source_layernum=202,
        from_layername="Metal3",
        to_layername="Metal3",
        direction="x",
    )
)


# ======================== simulation ================================

materials_list, dielectrics_list, metals_list = stackup_reader.read_substrate(XML_filename)
layernumbers = metals_list.getlayernumbers()
layernumbers.extend(simulation_ports.portlayers)

allpolygons = gds_reader.read_gds(
    gds_filename,
    layernumbers,
    purposelist=[0],
    metals_list=metals_list,
    preprocess=preprocess_gds,
    merge_polygon_size=merge_polygon_size,
)

wavelength_air = 3e8 / fstop
max_cellsize = (wavelength_air / unit) / (sqrt(materials_list.eps_max) * cells_per_wavelength)


# ======================== create model, run, and post-process ================================

excite_ports_list = [[1], [2]]
for excite_ports in excite_ports_list:
    FDTD = openEMS(EndCriteria=exp(energy_limit / 10 * log(10)))
    FDTD.SetGaussExcite((fstart + fstop) / 2, (fstop - fstart) / 2)
    FDTD.SetBoundaryCond(Boundaries)
    FDTD = simulation_setup.setupSimulation(
        excite_ports,
        simulation_ports,
        FDTD,
        materials_list,
        dielectrics_list,
        metals_list,
        allpolygons,
        max_cellsize,
        refined_cellsize,
        margin,
        unit,
        xy_mesh_function=util_meshlines.create_xy_mesh_from_polygons,
    )
    simulation_setup.runSimulation(
        excite_ports,
        FDTD,
        sim_path,
        model_basename,
        preview_only,
        postprocess_only,
    )


if not preview_only:
    print("Begin data evaluation")

    def differential_capacitance_from_admittance(frequency, differential_admittance):
        capacitance = np.full(frequency.shape, np.nan, dtype=float)
        valid = (frequency > 0) & (np.abs(np.imag(differential_admittance)) > 0)
        capacitance[valid] = np.imag(differential_admittance[valid]) / (2.0 * np.pi * frequency[valid])
        return capacitance

    f = np.linspace(fstart, fstop, numfreq)

    s11 = utilities.calculate_Sij(1, 1, f, sim_path, simulation_ports)
    s21 = utilities.calculate_Sij(2, 1, f, sim_path, simulation_ports)
    s12 = utilities.calculate_Sij(1, 2, f, sim_path, simulation_ports)
    s22 = utilities.calculate_Sij(2, 2, f, sim_path, simulation_ports)

    z0 = simulation_ports.get_port_by_number(1).port_Z0
    y0 = 1.0 / z0
    denominator = (1 + s11) * (1 + s22) - s12 * s21
    y11 = y0 * ((1 - s11) * (1 + s22) + s12 * s21) / denominator
    y12 = y0 * (-2 * s12) / denominator
    y21 = y0 * (-2 * s21) / denominator
    y22 = y0 * ((1 + s11) * (1 - s22) + s12 * s21) / denominator
    ydd = 0.5 * (y11 - y12 - y21 + y22)
    zdd = 1.0 / ydd
    cdd = differential_capacitance_from_admittance(f, ydd)
    target_frequency = 60e9
    target_index = np.argmin(np.abs(f - target_frequency))

    s2p_name = os.path.join(sim_path, model_basename + ".s2p")
    utilities.write_snp(np.array([[s11, s21], [s12, s22]]), f, s2p_name)

    print("\nStarting plots")

    if np.isfinite(cdd[target_index]):
        print(
            f"Extracted differential capacitance at {f[target_index] / 1e9:.1f} GHz: "
            f"{cdd[target_index] * 1e15:.2f} fF"
        )

    figure()
    plot(f / 1e9, np.real(zdd), "k-", linewidth=2, label="Re(Zdd) [Ohm]")
    plot(f / 1e9, np.imag(zdd), "r-", linewidth=2, label="Im(Zdd) [Ohm]")
    grid()
    legend()
    xlabel("Frequency (GHz)")
    ylabel("Impedance (Ohm)")

    valid_capacitance = np.isfinite(cdd)

    figure()
    plot(
        f[valid_capacitance] / 1e9,
        cdd[valid_capacitance] * 1e15,
        "k-",
        linewidth=2,
        label="Differential capacitance from Ydd [fF]",
    )
    if np.isfinite(cdd[target_index]):
        target_frequency_ghz = f[target_index] / 1e9
        target_capacitance_ff = cdd[target_index] * 1e15
        plot(target_frequency_ghz, target_capacitance_ff, "ro", label="Capacitance at 60 GHz")
        annotate(
            f"{target_capacitance_ff:.2f} fF at {target_frequency_ghz:.1f} GHz",
            xy=(target_frequency_ghz, target_capacitance_ff),
            xytext=(10, 10),
            textcoords="offset points",
            arrowprops=dict(arrowstyle="->"),
        )
    grid()
    legend()
    xlabel("Frequency (GHz)")
    ylabel("Capacitance (fF)")

    show()
