#!/usr/bin/perl
# Error statistics generated from log file: /workspace/sample.log
# Generated on: Mon Oct 27 19:19:04 2025

my $total_errors = 5;
my %error_counts = (
    'Database connection failed' => 2,
    'File not found' => 1,
    'Invalid credentials' => 1,
    'Timeout occurred' => 1,
);

# Print summary
print "Total errors found: $total_errors\n";
print "Error breakdown:\n";
foreach my $error (sort keys %error_counts) {
    print "  $error: $error_counts{$error}\n";
}
