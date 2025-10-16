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

# Function to parse log and count errors
sub parse_log_and_count_errors {
    my ($log_file) = @_;
    
    # Check if log file exists
    unless (-e $log_file) {
        die "Log file '$log_file' does not exist!\n";
    }
    
    my %error_counts = ();
    my $total_errors = 0;
    
    open(my $fh, '<', $log_file) or die "Cannot open log file '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        
        # Look for common error patterns
        if ($line =~ /(ERROR|FATAL|CRITICAL)/i) {
            $total_errors++;
            
            # Extract error type
            if ($line =~ /(ERROR|FATAL|CRITICAL)/i) {
                my $error_type = uc($1);
                $error_counts{$error_type}++;
            }
        }
    }
    
    close($fh);
    
    return (\%error_counts, $total_errors);
}

# Main script
print "Log File Parser - Error Counter\n";
print "===============================\n";

# Get log file from command line argument or use default
my $log_file = $ARGV[0] || '/workspace/sample.log';

print "Parsing log file: $log_file\n";

# Parse the log file
my ($error_counts_ref, $total_errors) = parse_log_and_count_errors($log_file);

# Generate random filename
my $random_filename = generate_random_filename();
print "Generated random filename: $random_filename\n";

# Write results to the random-named Perl file
open(my $out_fh, '>', $random_filename) or die "Cannot create output file '$random_filename': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# Error count statistics generated from log file: $log_file\n";
print $out_fh "# Generated on: " . localtime() . "\n\n";
print $out_fh "my \$total_errors = $total_errors;\n";
print $out_fh "my \%error_counts = (\n";

foreach my $error_type (sort keys %$error_counts_ref) {
    print $out_fh "    '$error_type' => " . $error_counts_ref->{$error_type} . ",\n";
}

print $out_fh ");\n\n";
print $out_fh "# Print results\n";
print $out_fh "print \"Total errors found: \$total_errors\\n\";\n";
print $out_fh "foreach my \$type (sort keys \%error_counts) {\n";
print $out_fh "    print \"\$type: \$error_counts{\$type}\\n\";\n";
print $out_fh "}\n";

close($out_fh);

print "Results saved to: $random_filename\n";

# Display results
print "\nResults:\n";
print "Total errors found: $total_errors\n";
foreach my $error_type (sort keys %$error_counts_ref) {
    print "$error_type: " . $error_counts_ref->{$error_type} . "\n";
}