#!/usr/bin/perl
use strict;
use warnings;

# Пример текста с email
my $text = "Контактная информация: john.doe\@example.com, jane.smith\@test.org, invalid-email, admin\@site.ru";

# Регулярное выражение для поиска email
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Поиск и вывод найденных email
while ($text =~ /($email_regex)/g) {
    print "Найден email: $1\n";
}