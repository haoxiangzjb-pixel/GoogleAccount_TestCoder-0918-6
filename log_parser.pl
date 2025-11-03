#!/usr/bin/perl
use strict;
use warnings;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    $random_name .= $chars[rand @chars] for 1..$length;
    return $random_name . '.pl';
}

# Check if log file is provided as argument
if (@ARGV != 1) {
    print "Usage: $0 <log_file>\n";
    exit 1;
}

my $log_file = $ARGV[0];

# Check if log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Open and read the log file
open(my $fh, '<', $log_file) or die "Cannot open file '$log_file': $!";

my $error_count = 0;
my @error_lines = ();

while (my $line = <$fh>) {
    chomp $line;
    if ($line =~ /ERROR/i) {
        $error_count++;
        push @error_lines, $line;
    }
}

close($fh);

# Print results
print "Total ERROR entries found: $error_count\n";
print "\nError entries:\n";
foreach my $error_line (@error_lines) {
    print "$error_line\n";
}

# Generate a random filename for the output
my $output_file = generate_random_filename();

# Write the results to the randomly named Perl file
open(my $out_fh, '>', $output_file) or die "Cannot create output file '$output_file': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";
print $out_fh "# Log parsing results\n";
print $out_fh "# Generated on: " . localtime() . "\n\n";
print $out_fh "# Total errors found: $error_count\n";
print $out_fh "# Log file processed: $log_file\n\n";
print $out_fh "# Error entries:\n";
foreach my $error_line (@error_lines) {
    print $out_fh "# $error_line\n";
}
print $out_fh "\n# You can use this script as a module for further processing\n";

close($out_fh);

print "\nResults saved to: $output_file\n";