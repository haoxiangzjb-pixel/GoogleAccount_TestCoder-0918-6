#!/usr/bin/perl
use strict;
use warnings;
use List::Util qw(shuffle);

# Crear un array de ejemplo
my @array = (1..10);

print "Array original: @array\n";

# Manipulaciones
push @array, 11;                    # Añadir un elemento
print "Después de push: @array\n";

my $popped = pop @array;            # Eliminar último elemento
print "Elemento eliminado con pop: $popped\n";
print "Array después de pop: @array\n";

unshift @array, 0;                  # Añadir al inicio
print "Después de unshift: @array\n";

my $shifted = shift @array;         # Eliminar primer elemento
print "Elemento eliminado con shift: $shifted\n";
print "Array después de shift: @array\n";

@array = reverse @array;            # Invertir el array
print "Array invertido: @array\n";

@array = shuffle @array;            # Mezclar aleatoriamente
print "Array mezclado: @array\n";

# Guardar el array manipulado en un archivo con nombre aleatorio
my $random_name = 'array_output_' . int(rand(10000)) . '.txt';
open my $fh, '>', $random_name or die "No se puede abrir el archivo '$random_name': $!";
print $fh "Array manipulado:\n";
print $fh join(', ', @array), "\n";
close $fh;

print "El array manipulado ha sido guardado en: $random_name\n";