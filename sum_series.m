% Bucle en MATLAB que calcula la suma de una serie
n = 100; % Número de términos en la serie
suma = 0; % Inicializar la suma

for i = 1:n
    suma = suma + 1/i^2; % Ejemplo: serie 1/n^2
end

fprintf('La suma de la serie es: %f\n', suma);