import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import os

# --- CSV files (must be in the same folder as the script) ---
vin_file = 'csv/vin.csv.HB.FD.csv'
iin_file = 'csv/Iin.csv.HB.FD.csv'
vout_file = 'csv/vout.csv.HB.FD.csv'
iout_file = 'csv/Iout.csv.HB.FD.csv'
target_freq_hz = 60e9

# --- Read CSV files ---
Vin_csv = pd.read_csv(vin_file, comment='#')
Iin_csv = pd.read_csv(iin_file, comment='#')
Vout_csv = pd.read_csv(vout_file, comment='#')
Iout_csv = pd.read_csv(iout_file, comment='#')

# --- Create complex numbers directly from the columns ---
vin_complex = Vin_csv['Re(V(VIN))'] + 1j * Vin_csv['Im(V(VIN))']
vout_complex = Vout_csv['Re(V(VOUT))'] + 1j * Vout_csv['Im(V(VOUT))']
Iin_complex = Iin_csv['Re(I(VPR2))'] + 1j * Iin_csv['Im(I(VPR2))']
Iout_complex = Iout_csv['Re(I(VPR3))'] + 1j * Iout_csv['Im(I(VPR3))']

# --- Check if the FREQ column exists, otherwise create it at 50 GHz ---
if 'FREQ' in Iin_csv.columns:
    freq_column = Iin_csv['FREQ']
else:
    freq_column = target_freq_hz

# --- Create the full DataFrame ---
power_df = pd.DataFrame({
    'Freq': freq_column,
    'Vin': vin_complex,
    'Vout': vout_complex,
    'Iin': Iin_complex,
    'Iout': Iout_complex
})

# --- Compute real powers ---
power_df['P_in'] = np.real(power_df['Vin'] * np.conj(power_df['Iin']))
power_df['P_out'] = np.real(power_df['Vout'] * np.conj(power_df['Iout']))

# --- Filter for 50 GHz ---
df_target_freq = power_df[np.isclose(power_df['Freq'], target_freq_hz)].copy()

if df_target_freq.empty:
    available_freqs_ghz = ', '.join(
        f'{freq / 1e9:.0f}' for freq in sorted(power_df['Freq'].dropna().unique())
    )
    raise ValueError(
        f'No rows found at {target_freq_hz / 1e9:.0f} GHz. '
        f'Available FREQ values are: {available_freqs_ghz} GHz.'
    )

# --- Compute powers in dBm ---
df_target_freq['Pindbm'] = (10 * np.log10(df_target_freq['P_in'] * 1000)) 
df_target_freq['Poutdbm'] = (10 * np.log10(df_target_freq['P_out'] * 1000)) 

# --- Plot ---
plt.figure(figsize=(6, 4))
plt.plot(df_target_freq['Pindbm'], df_target_freq['Poutdbm'], marker='o')
plt.xlabel('Input Power (dBm)')
plt.ylabel('Output Power (dBm)')
plt.title(f'Input vs Output Power at {target_freq_hz / 1e9:.0f} GHz')
#plt.xlim(-20, -2)
#plt.ylim(-10, 10)
plt.grid(True)

# --- Save plot ---
plot_path = 'output_power_vs_input.png'
plt.savefig(plot_path, dpi=300)
plt.show()

# --- Reset index on the filtered DataFrame to work with ordered indices ---
df_target_freq = df_target_freq.reset_index(drop=True)

# --- Compute Gain ---
Gain_db = df_target_freq['Poutdbm'] - df_target_freq['Pindbm']

# --- Find P1dB ---
max_gain = Gain_db.max()
max_gain_array = np.full(len(df_target_freq), max_gain)
max_gain_array_subtract = max_gain_array - Gain_db
max_gain_final = max_gain_array_subtract - 1
P1db_curve = abs(max_gain_final)
P1db_index = np.argmin(P1db_curve)

# --- Corresponding values using .iloc ---
Po_p1db = P1db_curve[P1db_index]
Pi_p1db = df_target_freq['Pindbm'].iloc[P1db_index]

# --- Maximum Gain ---
max_gain_db = max_gain

# --- Plot Gain vs Input Power ---
plt.figure(figsize=(6,4))
plt.plot(df_target_freq['Pindbm'], Gain_db, label=f'Gain (max = {max_gain_db:.2f} dB)')
plt.axvline(x=Pi_p1db, color='red', linestyle='--', label=f'P1dB = {Pi_p1db:.2f} dBm')
plt.axhline(y=max_gain_db, color='blue', linestyle='--', label=f'Max Gain = {max_gain_db:.2f} dB')
plt.xlabel("Input Power (dBm)")
plt.ylabel("Gain (dB)")
plt.title(f"Av vs IP at {target_freq_hz / 1e9:.0f} GHz")
#plt.xlim(-20, -1)
#plt.ylim(5, 15)
plt.grid(True)
plt.legend(fontsize=6)

# --- Save plot ---
plot_path = os.path.join('.', 'gain_vs_input_power.png')
plt.savefig(plot_path, dpi=300)
plt.show()

print("DONE ✅")
