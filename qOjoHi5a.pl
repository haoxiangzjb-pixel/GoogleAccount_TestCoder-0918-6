#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..$length) {
        $random_string .= $chars[rand @chars];
    }
    return $random_string . ".pl";
}

# Function to count errors in a log file
sub count_errors {
    my ($log_file) = @_;
    open my $fh, '<', $log_file or die "Cannot open log file '$log_file': $!";
    
    my $error_count = 0;
    my $warning_count = 0;
    my $critical_count = 0;
    
    while (my $line = <$fh>) {
        chomp $line;
        if ($line =~ /error/i) {
            $error_count++;
        }
        if ($line =~ /warning/i) {
            $warning_count++;
        }
        if ($line =~ /critical/i) {
            $critical_count++;
        }
    }
    
    close $fh;
    
    return ($error_count, $warning_count, $critical_count);
}

# Main script
print "Log File Error Counter\n";
print "======================\n";

# Check if log file is provided as argument
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path>\n";
    print "Example: $0 /path/to/application.log\n";
    exit 1;
}

my $log_file = $ARGV[0];

# Check if the log file exists
unless (-e $log_file) {
    die "Log file '$log_file' does not exist!\n";
}

# Count errors in the log file
my ($errors, $warnings, $criticals) = count_errors($log_file);

# Print the results
print "Log file: $log_file\n";
print "Errors found: $errors\n";
print "Warnings found: $warnings\n";
print "Critical issues found: $criticals\n";

# Generate a random filename for the saved script
my $random_filename = generate_random_filename();

# Get the content of this script and save it with a random name
my $script_content = do { local $/; open my $script_fh, '<', __FILE__; <$script_fh> };
$random_filename = generate_random_filename();

open my $out_fh, '>', $random_filename or die "Cannot create file '$random_filename': $!";
print $out_fh $script_content;
close $out_fh;

print "Script saved as: $random_filename\n";