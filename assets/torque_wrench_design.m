% MAE 3270 Last HW - torque wrench hand calculations
% Units: inches, lbf, psi. Handle = cantilever, load P = M/L at distance L.
clear; clc;

M = 600;          % rated torque (in-lbf)
a = 0.04;         % assumed crack depth (in)
adrive = 0.375;   % drive side length (in)
Lneck  = 0.10;    % exposed drive length (0.5 total - 0.4 clamped) (in)

% ---- Baseline (inputs given in the assignment) --------------------------
base.name = 'Baseline, M42 steel';
base.L = 16;  base.h = 0.45;  base.b = 0.50;
base.E = 32e6;  base.nu = 0.29;
base.su = 370e3; base.KIC = 15e3; base.sfat = 150e3; base.rho = 0.29;

% ---- Final design -------------------------------------------------------
des.name = 'Final design, Custom 465 H950';
des.L = 16;  des.h = 0.3125;  des.b = 0.50;
des.E = 28.7e6;      % Granta: 28.1e6 to 29.5e6
des.nu = 0.30;       % Granta: 0.274 to 0.286 (little effect on bending)
des.su = 239e3;      % yield, data sheet (Granta: 223e3 to 242e3)
des.KIC = 89e3;      % data sheet (Granta: 61.4e3 to 75.1e3)
sut = 254e3;         % ultimate strength, data sheet
% S-N estimate: 0.75*Su at 10^3 cycles, 100 ksi at 10^6 cycles (steel, Su > 200 ksi)
B = -log10(0.75*sut/100e3)/3;
A = (0.75*sut)^2/100e3;
des.sfat = A*(1e5)^B;   % Granta: 124e3 to 150e3 at 1e5 cycles, R = -1
des.rho = 0.283;        % 7.83 g/cm^3, data sheet

designs = {base, des};
for i = 1:2
    d = designs{i};
    sigma = 6*M/(d.b*d.h^2);               % max bending stress
    delta = 4*M*d.L^2/(d.E*d.b*d.h^3);     % load point deflection
    K     = 1.12*sigma*sqrt(pi*a);         % shallow edge crack
    tau   = M/(0.208*adrive^3);            % square drive, torsion
    G     = d.E/(2*(1 + d.nu));
    twist = M*Lneck/(0.141*adrive^4*G);    % twist of exposed drive neck (rad)
    fprintf('\n%s\n', d.name);
    fprintf('  load point deflection      = %.3f in\n', delta);
    fprintf('  max normal stress          = %.2f ksi\n', sigma/1e3);
    fprintf('  fatigue strength used      = %.1f ksi\n', d.sfat/1e3);
    fprintf('  Xo (strength)              = %.2f\n', d.su/sigma);
    fprintf('  XK (crack growth)          = %.2f\n', d.KIC/K);
    fprintf('  XS (fatigue)               = %.2f\n', d.sfat/sigma);
    fprintf('  handle weight (length L)   = %.2f lb\n', d.b*d.h*d.L*d.rho);
    fprintf('  drive shear, von Mises     = %.1f, %.1f ksi\n', tau/1e3, sqrt(3)*tau/1e3);
    fprintf('  drive Xo, XS (von Mises)   = %.2f, %.2f\n', d.su/(sqrt(3)*tau), d.sfat/(sqrt(3)*tau));
    fprintf('  extra deflection, drive    = %.3f in\n', twist*d.L);
end

% ---- Sweep of h for the final material (b = 0.5 in) ---------------------
fprintf('\n   h      sigma   delta    Xo     XK     XS    W(lb)\n');
for h = [0.28 0.30 0.3125 0.33 0.35 0.375]
    s = 6*M/(des.b*h^2);
    fprintf('%6.4f %7.1f %7.3f %6.2f %6.2f %6.2f %6.2f\n', h, s/1e3, ...
        4*M*des.L^2/(des.E*des.b*h^3), des.su/s, ...
        des.KIC/(1.12*s*sqrt(pi*a)), des.sfat/s, des.b*h*des.L*des.rho);
end
