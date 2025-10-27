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

# Hash to store error counts
my %error_counts = ();
my $total_errors = 0;

# Open and read the log file
open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";

while (my $line = <$fh>) {
    chomp $line;
    
    # Look for lines containing ERROR
    if ($line =~ /ERROR/) {
        $total_errors++;
        
        # Extract the specific error message (everything after "ERROR")
        if ($line =~ /ERROR\s+(.+)/) {
            my $error_msg = $1;
            $error_counts{$error_msg}++;
        } else {
            # If there's no specific message after ERROR, count it as a general error
            $error_counts{"General ERROR"}++;
        }
    }
}

close($fh);

# Generate random filename for output
my $output_file = generate_random_filename();

# Write the results to the random-named .pl file
open(my $out_fh, '>', $output_file) or die "Could not create file '$output_file': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# Error statistics generated from log file: $log_file\n";
print $out_fh "# Generated on: " . localtime() . "\n\n";
print $out_fh "my \$total_errors = $total_errors;\n";
print $out_fh "my \%error_counts = (\n";

# Print each error and its count
foreach my $error (sort keys %error_counts) {
    my $count = $error_counts{$error};
    print $out_fh "    '$error' => $count,\n";
}

print $out_fh ");\n\n";
print $out_fh "# Print summary\n";
print $out_fh "print \"Total errors found: \$total_errors\\n\";\n";
print $out_fh "print \"Error breakdown:\\n\";\n";
print $out_fh "foreach my \$error (sort keys \%error_counts) {\n";
print $out_fh "    print \"  \$error: \$error_counts{\$error}\\n\";\n";
print $out_fh "}\n";

close($out_fh);

print "Log parsing completed!\n";
print "Total errors found: $total_errors\n";
print "Results saved to: $output_file\n";

# Print error breakdown
print "Error breakdown:\n";
foreach my $error (sort keys %error_counts) {
    print "  $error: $error_counts{$error}\n";
}