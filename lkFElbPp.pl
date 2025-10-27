#!/usr/bin/perl
# Error statistics generated from log file: /workspace/app.log
# Generated on: Mon Oct 27 19:19:13 2025

my $total_errors = 7;
my %error_counts = (
    'Connection timeout to database' => 3,
    'Disk space full' => 1,
    'File permission denied' => 1,
    'Invalid API key' => 2,
);

# Print summary
print "Total errors found: $total_errors\n";
print "Error breakdown:\n";
foreach my $error (sort keys %error_counts) {
    print "  $error: $error_counts{$error}\n";
}
