% =========================================================================
% Title:   Vendor-Centric Diagnostic of Traditional Public Markets
%          Complete Figure Generation Script (Version 4 — Percentage Aligned)
% Project: Municipal Market "Sauces 9", Guayaquil, Ecuador (2026)
% =========================================================================

clear; clc; close all;
rng(2026);

C_BLUE   = [0.20, 0.40, 0.65];
C_ORANGE = [0.85, 0.40, 0.10];
C_GREEN  = [0.18, 0.60, 0.35];
C_RED    = [0.80, 0.15, 0.15];
C_PURPLE = [0.50, 0.25, 0.70];
C_GREY   = [0.45, 0.45, 0.45];
C_TEAL   = [0.20, 0.50, 0.55];
FONT_SZ  = 10;

outDir = 'figures_V4';
if ~exist(outDir, 'dir')
    mkdir(outDir);
end

% Paso 1: Fig. 1 — Actividades comerciales en porcentaje (n = 201)
sectors  = {'Vegetables', 'Groceries', 'Misc. Goods', 'Fruits', ...
            'Seafood', 'Poultry', 'Prep. Foods', 'Others'};
freq_act = [62, 29, 27, 19, 15, 11, 10, 28];
pct_act  = (freq_act / sum(freq_act)) * 100;

fig1 = figure('Color', 'white', 'Position', [100 100 720 430]);
bar(pct_act, 'FaceColor', C_BLUE, 'EdgeColor', 'none');
set(gca, 'XTick', 1:numel(sectors), 'XTickLabel', sectors, ...
    'TickLabelInterpreter', 'none', 'FontSize', FONT_SZ, 'Box', 'off');
xlabel('Commercial Sector', 'FontSize', FONT_SZ + 1);
ylabel('Share of Vendors (%)', 'FontSize', FONT_SZ + 1);
xtickangle(25); grid on; ylim([0 38]);
for k = 1:numel(pct_act)
    text(k, pct_act(k) + 0.8, sprintf('%.1f%%', pct_act(k)), ...
        'HorizontalAlignment', 'center', 'FontSize', 8.5, 'FontWeight', 'bold');
end
save_fig(fig1, 'vendor_activity', outDir);

% Paso 2: Fig. 2 — Cumplimiento administrativo en porcentaje (n = 201)
params_adm   = {'Occupancy Permit', 'Operating Tax', ...
                'Cadastral Registry', 'Price List Display'};
compliant    = [197, 198, 195, 189];
noncompliant = [4,   3,   6,   12];
pct_comp     = (compliant / 201) * 100;
pct_nonc     = (noncompliant / 201) * 100;
data_adm_pct = [pct_comp; pct_nonc]';

fig2 = figure('Color', 'white', 'Position', [100 100 720 440]);
b2 = bar(data_adm_pct, 'grouped');
b2(1).FaceColor = C_GREEN; b2(2).FaceColor = C_RED;
b2(1).EdgeColor = 'none';  b2(2).EdgeColor = 'none';
set(gca, 'XTick', 1:numel(params_adm), 'XTickLabel', params_adm, ...
    'TickLabelInterpreter', 'none', 'FontSize', FONT_SZ, 'Box', 'off');
xlabel('Administrative Parameter', 'FontSize', FONT_SZ + 1);
ylabel('Share of Stalls (%)', 'FontSize', FONT_SZ + 1);
xtickangle(20); grid on; ylim([0 118]);
for c = 1:2
    x_pos = b2(c).XEndPoints;
    y_pos = b2(c).YEndPoints;
    for j = 1:numel(y_pos)
        text(x_pos(j), y_pos(j) + 1.5, sprintf('%.1f%%', y_pos(j)), ...
            'HorizontalAlignment', 'center', 'FontSize', 8);
    end
end
legend({'Compliant (%)', 'Non-Compliant (%)'}, 'Location', 'northoutside', ...
    'Orientation', 'horizontal', 'FontSize', 9, 'Box', 'off');
save_fig(fig2, 'vendor_permits', outDir);

% Paso 3: Fig. 3 — Evaluación del andén en porcentaje
dock_vals   = [62.69, 33.83, 3.48];
dock_labels = {'Adequate and Orderly (62.69%)', ...
               'Conflictive / Insufficient (33.83%)', ...
               'Chaotic / Uncontrolled (3.48%)'};
dock_colors = [C_BLUE; [0.95, 0.60, 0.10]; C_RED];

fig3 = figure('Color', 'white', 'Position', [100 100 640 460]);
p = pie(dock_vals);
for k = 1:2:length(p)
    p(k).FaceColor = dock_colors((k + 1) / 2, :);
    p(k).EdgeColor = 'white';
end
for k = 2:2:length(p)
    p(k).FontSize = 9.5; p(k).FontWeight = 'bold';
end
legend(dock_labels, 'Location', 'southoutside', ...
    'Orientation', 'vertical', 'FontSize', 9, 'Box', 'off');
save_fig(fig3, 'vendor_dock', outDir);

% Paso 4: Fig. 4 — Adopción digital en porcentaje (n = 201)
dig_labels = {'Basic Usage', 'Habitual Use', 'No Digital Tools'};
dig_pct    = ([91, 56, 54] / 201) * 100;

fig4 = figure('Color', 'white', 'Position', [100 100 640 430]);
bar(dig_pct, 'FaceColor', C_PURPLE, 'EdgeColor', 'none');
set(gca, 'XTick', 1:3, 'XTickLabel', dig_labels, ...
    'TickLabelInterpreter', 'none', 'FontSize', FONT_SZ, 'Box', 'off');
xlabel('Adoption Level', 'FontSize', FONT_SZ + 1);
ylabel('Share of Vendors (%)', 'FontSize', FONT_SZ + 1);
grid on; ylim([0 55]);
for k = 1:3
    text(k, dig_pct(k) + 1.0, sprintf('%.1f%%', dig_pct(k)), ...
        'HorizontalAlignment', 'center', 'FontSize', 9, 'FontWeight', 'bold');
end
save_fig(fig4, 'vendor_digital', outDir);

% Paso 5: Fig. 5 — Tendencia de ventas en porcentaje (n = 200 respuestas válidas)
sales_labels = {'Decreased', 'Maintained', 'Increased'};
sales_pct    = ([103, 88, 9] / 200) * 100;
sales_colors = [C_RED; C_GREY; C_GREEN];

fig5 = figure('Color', 'white', 'Position', [100 100 640 430]);
bh5 = bar(sales_pct, 'FaceColor', 'flat', 'EdgeColor', 'none');
for k = 1:3
    bh5.CData(k, :) = sales_colors(k, :);
end
set(gca, 'XTick', 1:3, 'XTickLabel', sales_labels, ...
    'TickLabelInterpreter', 'none', 'FontSize', FONT_SZ, 'Box', 'off');
xlabel('Sales Trend (Compared to Previous Year)', 'FontSize', FONT_SZ + 1);
ylabel('Share of Vendors (%)', 'FontSize', FONT_SZ + 1);
grid on; ylim([0 60]);
for k = 1:3
    text(k, sales_pct(k) + 1.1, sprintf('%.1f%%', sales_pct(k)), ...
        'HorizontalAlignment', 'center', 'FontSize', 9, 'FontWeight', 'bold');
end
save_fig(fig5, 'vendor_sales', outDir);

% Paso 6: Fig. 6 — Frecuencia de dolor musculoesquelético en porcentaje (n = 201)
pain_labels = {'Never', 'Rarely', 'Frequently', 'Always'};
pain_pct    = ([82, 64, 48, 7] / 201) * 100;

fig6 = figure('Color', 'white', 'Position', [100 100 640 430]);
plot(1:4, pain_pct, '-o', 'Color', [0.50, 0.10, 0.10], ...
    'LineWidth', 2.2, 'MarkerSize', 8, 'MarkerFaceColor', [0.50, 0.10, 0.10]);
set(gca, 'XTick', 1:4, 'XTickLabel', pain_labels, ...
    'TickLabelInterpreter', 'none', 'FontSize', FONT_SZ, 'Box', 'off');
xlabel('Pain Frequency', 'FontSize', FONT_SZ + 1);
ylabel('Share of Vendors (%)', 'FontSize', FONT_SZ + 1);
grid on; ylim([0 50]);
for k = 1:4
    text(k, pain_pct(k) + 1.2, sprintf('%.1f%%', pain_pct(k)), ...
        'HorizontalAlignment', 'center', 'FontSize', 9, 'FontWeight', 'bold');
end
save_fig(fig6, 'vendor_pain', outDir);

% Paso 7: Fig. 7 — Simulación Monte Carlo (N = 10,000)
N_iterations = 10000;
mu_target    = 51.4;
sigma_target = 15.8;
sigma_ln = sqrt(log(1 + (sigma_target / mu_target)^2));
mu_ln    = log(mu_target) - 0.5 * sigma_ln^2;

base_times = lognrnd(mu_ln, sigma_ln, N_iterations, 1);
peak_mask  = rand(N_iterations, 1) < 0.65;
shock_mult = ones(N_iterations, 1);
shock_mult(peak_mask) = 1.06;
simulated_unload_times = base_times .* shock_mult;
simulated_unload_times = simulated_unload_times * (mu_target / mean(simulated_unload_times));

mean_time          = mean(simulated_unload_times);
std_time           = std(simulated_unload_times);
critical_delay_pct = (sum(simulated_unload_times > 60) / N_iterations) * 100;

fig7 = figure('Color', 'white', 'Position', [150, 150, 760, 460]);
histogram(simulated_unload_times, 45, 'Normalization', 'pdf', ...
    'FaceColor', C_TEAL, 'EdgeColor', 'white', 'LineWidth', 0.4); hold on;
[pdf_y, pdf_x] = ksdensity(simulated_unload_times);
plot(pdf_x, pdf_y, 'LineWidth', 2.4, 'Color', C_ORANGE);
xline(60, '--', 'Color', C_RED, 'LineWidth', 1.8);
text(62.5, max(pdf_y) * 0.86, ...
    sprintf('Threshold = 60 min\nP(T > 60) = %.1f%%\n\\mu = %.1f min, \\sigma = %.1f min', ...
    critical_delay_pct, mean_time, std_time), ...
    'Color', C_RED, 'FontSize', 9, 'FontWeight', 'bold', ...
    'BackgroundColor', 'white', 'EdgeColor', [0.85 0.85 0.85], 'Margin', 4);
xlabel('Simulated Unloading Duration (Minutes)', 'FontSize', FONT_SZ + 1);
ylabel('Probability Density Function (PDF)', 'FontSize', FONT_SZ + 1);
legend({'Simulation Histogram', 'Kernel Density Fit'}, 'Location', 'northeast', 'FontSize', 9);
grid on; box on; xlim([0 140]);
save_fig(fig7, 'montecarlomercado', outDir);

% Paso 8: Fig. 8 — Análisis de sensibilidad
sens_labels = {'Credit Access', 'Wholesale Price Volatility', ...
               'Digital Adoption', 'Dock Turnaround', 'Electrical Stability'};
sens_vals   = [-0.18, -0.31, 0.28, 0.35, 0.42];
colors_sens = zeros(numel(sens_vals), 3);
for i = 1:numel(sens_vals)
    if sens_vals(i) < 0
        colors_sens(i, :) = C_RED;
    else
        colors_sens(i, :) = C_GREEN;
    end
end

fig8 = figure('Color', 'white', 'Position', [100 100 720 400]);
bh8 = barh(sens_vals, 'FaceColor', 'flat', 'EdgeColor', 'none');
bh8.CData = colors_sens;
set(gca, 'YTick', 1:numel(sens_labels), 'YTickLabel', sens_labels, ...
    'TickLabelInterpreter', 'none', 'FontSize', FONT_SZ, 'Box', 'off');
xlabel('Sensitivity Coefficient (Standardized Regression)', 'FontSize', FONT_SZ + 1);
xline(0, 'k-', 'LineWidth', 0.9); grid on; xlim([-0.42 0.52]);
for i = 1:numel(sens_vals)
    if sens_vals(i) >= 0
        text(sens_vals(i) + 0.012, i, sprintf('+%.2f', sens_vals(i)), ...
            'VerticalAlignment', 'middle', 'HorizontalAlignment', 'left', ...
            'FontSize', 8.5, 'FontWeight', 'bold', 'Color', C_GREEN);
    else
        text(sens_vals(i) - 0.012, i, sprintf('%.2f', sens_vals(i)), ...
            'VerticalAlignment', 'middle', 'HorizontalAlignment', 'right', ...
            'FontSize', 8.5, 'FontWeight', 'bold', 'Color', C_RED);
    end
end
save_fig(fig8, 'sensitivity_analysis', outDir);

% Paso 9: Fig. 9 — Diagrama estructural PLS-SEM
fig9 = figure('Color', 'white', 'Position', [100 100 820 480]);
axis off; xlim([0 1]); ylim([0 1]);
b_xi1 = [0.08, 0.72, 0.24, 0.15];
b_xi2 = [0.08, 0.44, 0.24, 0.15];
b_xi3 = [0.08, 0.16, 0.24, 0.15];
b_eta = [0.68, 0.44, 0.25, 0.16];

rectangle('Position', b_xi1, 'FaceColor', [0.78, 0.89, 0.96], 'EdgeColor', [0.25, 0.25, 0.25], 'LineWidth', 1.4, 'Curvature', 0.08);
text(b_xi1(1)+b_xi1(3)/2, b_xi1(2)+b_xi1(4)/2, {'Infrastructure', 'Stability (\xi_1)'}, 'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle', 'FontSize', 10, 'FontWeight', 'bold');

rectangle('Position', b_xi2, 'FaceColor', [1.00, 0.83, 0.74], 'EdgeColor', [0.25, 0.25, 0.25], 'LineWidth', 1.4, 'Curvature', 0.08);
text(b_xi2(1)+b_xi2(3)/2, b_xi2(2)+b_xi2(4)/2, {'Logistics', 'Friction (\xi_2)'}, 'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle', 'FontSize', 10, 'FontWeight', 'bold');

rectangle('Position', b_xi3, 'FaceColor', [0.78, 0.95, 0.80], 'EdgeColor', [0.25, 0.25, 0.25], 'LineWidth', 1.4, 'Curvature', 0.08);
text(b_xi3(1)+b_xi3(3)/2, b_xi3(2)+b_xi3(4)/2, {'Digital', 'Adoption (\xi_3)'}, 'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle', 'FontSize', 10, 'FontWeight', 'bold');

rectangle('Position', b_eta, 'FaceColor', [0.97, 0.96, 0.74], 'EdgeColor', [0.25, 0.25, 0.25], 'LineWidth', 1.5, 'Curvature', 0.08);
text(b_eta(1)+b_eta(3)/2, b_eta(2)+b_eta(4)/2+0.015, {'Commercial', 'Resilience (\eta)'}, 'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle', 'FontSize', 10, 'FontWeight', 'bold');
text(b_eta(1)+b_eta(3)/2, b_eta(2)+0.025, 'R^2 = 0.487 | Q^2 = 0.231', 'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle', 'FontSize', 8.5, 'FontWeight', 'bold', 'Color', [0.25, 0.25, 0.25]);

quiver(0.33, 0.78, 0.34, -0.22, 0, 'Color', C_GREEN, 'LineWidth', 2.2, 'MaxHeadSize', 0.25);
text(0.47, 0.71, 'H1: \beta = +0.499***', 'Color', C_GREEN, 'FontSize', 9.5, 'FontWeight', 'bold', 'HorizontalAlignment', 'center', 'BackgroundColor', 'white', 'Margin', 2);

quiver(0.33, 0.52, 0.34, 0.00, 0, 'Color', C_RED, 'LineWidth', 2.2, 'MaxHeadSize', 0.25);
text(0.49, 0.555, 'H2: \beta = -0.316***', 'Color', C_RED, 'FontSize', 9.5, 'FontWeight', 'bold', 'HorizontalAlignment', 'center', 'BackgroundColor', 'white', 'Margin', 2);

quiver(0.33, 0.25, 0.34, 0.22, 0, 'Color', C_GREEN, 'LineWidth', 2.2, 'MaxHeadSize', 0.25);
text(0.47, 0.31, 'H3: \beta = +0.355***', 'Color', C_GREEN, 'FontSize', 9.5, 'FontWeight', 'bold', 'HorizontalAlignment', 'center', 'BackgroundColor', 'white', 'Margin', 2);

text(0.08, 0.05, '*** p < 0.001 (bootstrapping = 5,000 subsamples)', 'FontSize', 8.5, 'Color', [0.40, 0.40, 0.40]);
save_fig(fig9, 'plssem_path_diagram', outDir);

% Paso 10: Fig. 10 — Cargas externas PLS-SEM
indicator_names = {'\xi_1 - Lighting adequacy', ...
                   '\xi_1 - Electrical reliability', ...
                   '\xi_1 - Refrigeration access', ...
                   '\xi_2 - Dock congestion (rev.)', ...
                   '\xi_2 - Wait-time category', ...
                   '\xi_3 - Digital tool level', ...
                   '\xi_3 - Training interest', ...
                   '\eta - Sales trend', ...
                   '\eta - Income diversification', ...
                   '\eta - Credit access'};
loadings    = [0.783, 0.812, 0.634, 0.801, 0.708, 0.836, 0.738, 0.792, 0.741, 0.616];
load_colors = [repmat(C_BLUE, 3, 1); repmat(C_RED, 2, 1); repmat(C_GREEN, 2, 1); repmat(C_PURPLE, 3, 1)];

fig10 = figure('Color', 'white', 'Position', [100 100 780 510]);
hold on;
for k = 1:numel(loadings)
    barh(k, loadings(k), 'FaceColor', load_colors(k, :), 'EdgeColor', 'none', 'BarWidth', 0.65);
    text(loadings(k) + 0.006, k, sprintf('%.3f', loadings(k)), 'VerticalAlignment', 'middle', 'HorizontalAlignment', 'left', 'FontSize', 8);
end
xline(0.70, '--k', 'LineWidth', 1.4);
text(0.703, 10.45, 'Threshold \lambda = 0.70', 'Color', 'k', 'FontSize', 8.5, 'FontWeight', 'bold', 'HorizontalAlignment', 'left');
set(gca, 'YTick', 1:numel(indicator_names), 'YTickLabel', indicator_names, 'FontSize', 9, 'Box', 'off');
xlabel('Outer Loading (\lambda)', 'FontSize', FONT_SZ + 1);
xlim([0.50 0.90]); ylim([0.4 10.9]); grid on;

h1 = bar(nan, nan, 'FaceColor', C_BLUE,   'EdgeColor', 'none');
h2 = bar(nan, nan, 'FaceColor', C_RED,    'EdgeColor', 'none');
h3 = bar(nan, nan, 'FaceColor', C_GREEN,  'EdgeColor', 'none');
h4 = bar(nan, nan, 'FaceColor', C_PURPLE, 'EdgeColor', 'none');
legend([h1 h2 h3 h4], {'\xi_1 Infrastructure Stability', '\xi_2 Logistics Friction', '\xi_3 Digital Adoption', '\eta Commercial Resilience'}, 'Location', 'southoutside', 'NumColumns', 2, 'FontSize', 8.5, 'Box', 'off');
save_fig(fig10, 'plssem_loadings', outDir);

function save_fig(fig, name, outDir)
    exportgraphics(fig, fullfile(outDir, [name '.png']), 'Resolution', 300);
    exportgraphics(fig, fullfile(outDir, [name '.pdf']));
end