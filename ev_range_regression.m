% Electric vehicle range estimation using linear regression
%
% Fits a straight line between one car specification (battery capacity,
% acceleration, top speed, gross weight) and the driving range, for city,
% highway and combined driving in cold and mild weather. Each fit is solved
% with the normal equations.
%
% Run it from this folder. It prints every result, writes results.csv and
% saves one figure per specification in docs/.

data = readtable(fullfile('data', 'evdataset01.csv'), 'VariableNamingRule', 'preserve');

predictors = {'Battery Capacity', 'Acceleration 0 - 100 km/h', ...
              'Top Speed', 'Gross Vehicle Weight (GVWR)'};
units      = {'kWh', 's', 'km/h', 'kg'};
file_names = {'battery-capacity', 'acceleration', 'top-speed', 'gross-weight'};
legend_at  = {'southeast', 'northeast', 'southeast', 'northwest'};

ranges = {'City - Cold Weather', 'Highway - Cold Weather', 'Combined - Cold Weather', ...
          'City - Mild Weather', 'Highway - Mild Weather', 'Combined - Mild Weather'};

out = fopen('results.csv', 'w');
fprintf(out, 'predictor,range,r,slope,intercept,mse_y_on_x,mse_x_on_y\n');

for j = 1:numel(predictors)
    fig = figure('Position', [100 100 1500 850]);
    x = data{:, predictors{j}};

    for i = 1:numel(ranges)
        y = data{:, ranges{i}};
        N = length(x);
        sum_xy = sum(x .* y);

        % Regression of y on x:  y = a + b*x
        A = [N sum(x); sum(x) sum(x.^2)];
        B = [sum(y); sum_xy];
        coeff_yx = A \ B;
        a = coeff_yx(1);
        b = coeff_yx(2);
        y_line = a + b * x;

        % Regression of x on y:  x = c + d*y
        C = [N sum(y); sum(y) sum(y.^2)];
        D = [sum(x); sum_xy];
        coeff_xy = C \ D;
        c = coeff_xy(1);
        d = coeff_xy(2);
        x_line = c + d * y;

        % Correlation coefficient. b and d always have the same sign,
        % and r takes that sign.
        r = sign(b) * sqrt(b * d);

        mse_yx = sum((y - y_line).^2) / N;
        mse_xy = sum((x - x_line).^2) / N;

        fprintf('%s vs %s: r = %.4f, range = %.3f*x + %.1f, MSE = %.4f\n', ...
                predictors{j}, ranges{i}, r, b, a, mse_yx);
        fprintf(out, '%s,%s,%.4f,%.4f,%.4f,%.4f,%.4f\n', ...
                predictors{j}, ranges{i}, r, b, a, mse_yx, mse_xy);

        subplot(2, 3, i);
        plot(x, y, 'o');
        hold on;
        plot(x, y_line, 'r-', 'LineWidth', 1.2);
        plot(x_line, y, 'b-', 'LineWidth', 1.2);
        title(sprintf('%s (r = %.2f)', ranges{i}, r));
        xlabel(sprintf('%s (%s)', predictors{j}, units{j}));
        ylabel('Range (km)');
        grid on;
        if i == 1
            legend({'Original data', 'Regression of y on x', 'Regression of x on y'}, ...
                   'Location', legend_at{j});
        end
    end

    print(fig, fullfile('docs', [file_names{j} '.png']), '-dpng', '-r110');
end

fclose(out);
