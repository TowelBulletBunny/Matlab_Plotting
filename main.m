clear; close all; clc;

% 10 Hz to 100 kHz
f = logspace(1, 5, 900);
w = 2*pi*f;

% Series RLC impedance and reactance
R = 10;
L = 3.3e-3;
C = 1e-6;

Z = R + 1j*(w*L - 1./(w*C));
Zmag = abs(Z);
X = imag(Z);
f0 = 1/(2*pi*sqrt(L*C));

% Gain across the capacitor
G_C = (1./(w*C)) ./ Zmag; % |V_C/Vin|
G_C_dB = 20*log10(G_C);

% 2D grids (R x f)
Rvec = linspace(1, 60, 80);
[Fg, Rg] = meshgrid(f, Rvec);
Wg = 2*pi*Fg;
Zg = Rg + 1j*(Wg*L - 1./(Wg*C));
Zgmag = abs(Zg);
G_Cg = (1./(Wg*C)) ./ Zgmag;
G_Cg_dB = 20*log10(G_Cg);

% Linear vs. log scale with subplots
subplot(2,1,1);plot(f,Zmag);grid
xlabel('Frequency (Hz)');ylabel('|Z| (\Omega)');title('Linear x-axis scale')
subplot(2,1,2);semilogx(f,Zmag);grid
xlabel('Frequency (Hz)');ylabel('|Z| (\Omega)');title('Linear x-axis scale')
subplot(2,1,2);semilogx(f,Zmag);grid
xlabel('Frequency (Hz)');ylabel('|Z| (\Omega)');title('Log x-axis scale')

% 2 y-axes and surface plot with tiled layouts
figure
tiledlayout(2, 1, 'TileSpacing','compact','Padding','compact');

nexttile
yyaxis left
semilogx(f, G_C_dB, 'LineWidth', 1.2);grid
ylabel('Gain (dB)')
yyaxis right
semilogx(f, X/1000, 'LineWidth', 1.2);
ylabel('X (k\Omega)')
xlabel('Frequency (Hz)');title('Impedance and reactance')
xline(f0, '--', 'f_0');

nexttile;
surf(Fg, Rg, G_Cg_dB, 'EdgeColor','none')
set(gca,'XScale','log');grid on;colorbar
xlabel('Frequency (Hz)'); ylabel('R (\Omega)'); zlabel('G_C (dB)');
title('Surface: capacitor gain vs frequency and R')





