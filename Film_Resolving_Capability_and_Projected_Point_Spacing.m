%% Film Resolving Capability and Projected Point Spacing

% values used for the comparison
W = 20000;                   % Screen width (mm)
g = 5;                       % Target separation (mm)
w = [48.56; 69.60; 69.60*90/70];

names = {'Conventional 70 mm', ...
         'IMAX 70 mm', ...
         'Proposed 90 mm'};

% work out the magnification for each film format
M = W./w;

% test film separations from 5 to 30 micrometers
p = (5:0.1:30)';
s = p*M.'/1000;
gap = 1000*g./M;

% make the plot
figure('Color', 'w', 'Position', [100 100 850 410])

curves = plot(p, s, 'LineWidth', 2);
hold on

yline(g, 'k--', '5 mm target', ...
      'LabelHorizontalAlignment', 'left')

plot(gap, g*ones(3, 1), 'ko', ...
     'MarkerFaceColor', 'w')

xlabel('Assumed minimum separation on film (\mum)')
ylabel('Projected spacing limit (mm)')

legend(curves, names, 'Location', 'northwest')

axis([5 30 0 14])

set(gca, 'FontSize', 12, ...
         'YGrid', 'on', 'Box', 'off')

% save a high resolution copy
exportgraphics(gcf, 'Fig1_PrintSpacing.png', ...
               'Resolution', 400)
