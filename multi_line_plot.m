% MATLAB script to plot multiple lines and save to a file with a random name
% Generate random filename
random_suffix = '';
for i = 1:10
    random_suffix = [random_suffix, char(randi([97, 122]))]; % Random lowercase letters
end
filename = ['multi_line_plot_', random_suffix, '.png'];

% Generate data for multiple lines
x = 0:0.1:10;
y1 = sin(x);
y2 = cos(x);
y3 = sin(x).*exp(-x/5);

% Create the plot with multiple lines
figure;
plot(x, y1, 'r-', 'LineWidth', 2); hold on;
plot(x, y2, 'b--', 'LineWidth', 2);
plot(x, y3, 'g-.', 'LineWidth', 2);
title('Multiple Lines Plot');
xlabel('X axis');
ylabel('Y axis');
legend('sin(x)', 'cos(x)', 'sin(x)*exp(-x/5)');
grid on;

% Save the plot to the file with random name
saveas(gcf, filename);

fprintf('Plot saved to %s\n', filename);