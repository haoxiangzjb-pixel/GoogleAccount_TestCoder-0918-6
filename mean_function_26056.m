function result = mean_function(data)
% MEAN_FUNCTION Вычисляет среднее значение массива данных
% Вход:
%   data - вектор или массив чисел
% Выход:
%   result - среднее значение элементов

    if isempty(data)
        result = NaN; % Возвращаем NaN, если массив пуст
    else
        result = sum(data(:)) / numel(data); % Вычисляем среднее
    end
end