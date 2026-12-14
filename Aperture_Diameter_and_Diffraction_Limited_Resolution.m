%% Aperture Diameter and Diffraction-Limited Resolution

% values used for the projection setup
W = 20000;                   % Screen width (mm)
L = 30000;                   % Projection distance (mm)
lambda = 550e-6;             % Wavelength (mm)

w90 = 69.60*90/70;
w = [48.56; 69.60; w90; w90];

% calculate the magnification and focal length
M = W./w;
f = L./(M+1);

% opening size at f/2.8 for each setup
D = f/2.8;
D(4) = D(2);                 % Fixed IMAX aperture

% diffraction limit on the screen
r = 1.22*lambda*L./D;

% range of lens openings to compare
d = 20:0.1:60;

% make the plot
figure('Color', 'w', 'Position', [100 100 850 410])

plot(d, 1.22*lambda*L./d, 'LineWidth', 2)
hold on

for j = 1:3
    plot([D(j) D(j)], [0.30 r(j)], ':', ...
         'Color', [0.55 0.55 0.55])
end

plot(D, r, 'ko', 'MarkerFaceColor', 'w', ...
     'MarkerSize', 7)

% label each setup
text(D(1)+1, r(1)+0.05, '5/70 at f/2.8')

text(D(2)+1, r(2)+0.09, ...
     {'IMAX at f/2.8 and 90 mm'; ...
      'with the IMAX opening'})

text(D(3)+1, r(3)+0.05, '90 mm at f/2.8')

xlabel('Lens opening diameter (mm)')
ylabel('Rayleigh separation on screen (mm)')

axis([20 60 0.30 1.05])

set(gca, 'FontSize', 12, ...
         'YGrid', 'on', 'Box', 'off')

% save a high resolution copy
exportgraphics(gcf, 'Fig2_Diffraction.png', ...
               'Resolution', 400)
