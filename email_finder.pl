#!/usr/bin/perl
use strict;
use warnings;

# Текст для поиска email-адресов
my $text = "Please contact us at support\@example.com or sales\@company.org for more information. You can also reach admin\@test.net";

# Поиск email-адресов с помощью регулярного выражения
my @emails = $text =~ /[\w\.\-]+@[\w\.\-]+\.\w+/g;

# Вывод найденных email-адресов
print "Found emails: " . join(", ", @emails) . "\n";

# Генерация случайного имени файла
my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
my $random_filename = "email_output_";
$random_filename .= $chars[rand @chars] for 1..10;
$random_filename .= ".txt";

# Сохранение результатов в файл со случайным именем
open(my $fh, '>', $random_filename) or die "Could not open file '$random_filename' $!";
print $fh "Found emails: " . join(", ", @emails) . "\n";
close($fh);

print "Results saved to: $random_filename\n";