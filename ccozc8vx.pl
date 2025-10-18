#!/usr/bin/perl
# Error analysis results for log file: /workspace/sample.log
# Generated on: Sat Oct 18 11:12:17 2025

use strict;
use warnings;

# Total errors found: 4
# Total lines processed: 10
# Error pattern used: ERROR|error|Error|failed|Failed

# Error details:
my @errors = (
    {
        line => 2,
        content => q{2023-06-15 10:00:02 ERROR Database connection failed},
        match => q{ERROR}
    },
    {
        line => 4,
        content => q{2023-06-15 10:00:04 ERROR File not found: config.txt},
        match => q{ERROR}
    },
    {
        line => 7,
        content => q{2023-06-15 10:00:07 ERROR Authentication failed},
        match => q{ERROR}
    },
    {
        line => 9,
        content => q{2023-06-15 10:00:09 ERROR Connection timeout},
        match => q{ERROR}
    },
);

# Print error summary
print "Log analysis results:\n";
print "Total errors found: 4\n";
print "Log file: /workspace/sample.log\n";
print "Error pattern: ERROR|error|Error|failed|Failed\n\n";
foreach my $error (@errors) {
    print "Line $error->{line} - $error->{match}: $error->{content}\n";
}
