%% MAE 3270 Torque Wrench Design Project

name = 'M42 Steel';
%from granta:
E = 32.1e6;            
Sy = 343e3;          
KIC = 14.1e3;          
Sf = 160e3;          
rho = 0.286;         
cost_per_lb = 5.17;     

%dimensions and force
L = 40;              
b = .5;            
h = .6;            

T = 600;         

a = 0.0075;            


%% CALCULATIONS

P = T/L;
I = b*h^3/12;

% Deflection at load point
delta = P*L^3/(3*E*I);

% Maximum bending stress
sigma_max = 6*T/(b*h^2);

% Strength safety factor
n_strength = Sy/sigma_max;

% Stress intensity factor
KI = 1.12*sigma_max*sqrt(pi*a);

% Fracture safety factor
n_fracture = KIC/KI;

% Fatigue safety factor
n_fatigue = Sf/sigma_max;


fprintf('\n');
fprintf('-------------------------------------\n');
fprintf('TORQUE WRENCH DESIGN RESULTS\n');
fprintf('-------------------------------------\n');

fprintf('Material: %s\n\n',name);

fprintf('Load point deflection = %.3f in\n',delta);
fprintf('Maximum stress        = %.2f ksi\n',sigma_max/1000);

fprintf('\nSafety Factors\n');
fprintf('Strength SF          = %.2f\n',n_strength);
fprintf('Fracture SF          = %.2f\n',n_fracture);
fprintf('Fatigue SF           = %.2f\n',n_fatigue);


fprintf('\nDesign Requirements Check\n');

%attain at least a deflection of 1 inch at the rated torque of 600 in-lbf.
if delta >= 1
    fprintf('PASS: Deflection >= 1 in\n');
else
    fprintf('FAIL: Deflection < 1 in\n');
end

%safety factor of Xo = 2 for yield or brittle failure (you pick which criterion based on whether you are using a brittle or ductile material)
if n_strength >= 2
    fprintf('PASS: Strength SF >= 2\n');
else
    fprintf('FAIL: Strength SF < 2\n');
end

%safety factor of XK = 2 for crack growth from an assumed crack of depth 0.04 inches (1 mm).

if n_fracture >= 2
    fprintf('PASS: Fracture SF >= 2\n');
else
    fprintf('FAIL: Fracture SF < 2\n');
end

%fatigue stress safety factor of XS = 1.5.
if n_fatigue >= 1.5
    fprintf('PASS: Fatigue SF >= 1.5\n');
else
    fprintf('FAIL: Fatigue SF < 1.5\n');
end

%economic and environmental considerations
% Weight estimate
volume = b*h*L;
weight = rho*volume;

% Material cost estimate
material_cost = weight*cost_per_lb;

fprintf('\nEconomics\n');
fprintf('Weight               = %.2f lb\n',weight);
fprintf('Material Cost        = $%.2f\n',material_cost);