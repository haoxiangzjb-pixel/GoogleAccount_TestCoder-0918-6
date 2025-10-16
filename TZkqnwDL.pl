#!/usr/bin/perl
# Error count statistics generated from log file: /workspace/sample.log
# Generated on: Thu Oct 16 12:28:46 2025

my $total_errors = 8;
my %error_counts = (
    'CRITICAL' => 1,
    'ERROR' => 5,
    'FATAL' => 2,
);

# Print results
print "Total errors found: $total_errors\n";
foreach my $type (sort keys %error_counts) {
    print "$type: $error_counts{$type}\n";
}
