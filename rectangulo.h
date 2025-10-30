#ifndef RECTANGULO_H
#define RECTANGULO_H

class Rectangulo {
private:
    double ancho;
    double alto;

public:
    // Constructor
    Rectangulo(double a, double b) : ancho(a), alto(b) {}

    // Método para calcular el área
    double area() const {
        return ancho * alto;
    }

    // Método para calcular el perímetro
    double perimetro() const {
        return 2 * (ancho + alto);
    }
};

#endif // RECTANGULO_H