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
if (@ARGV < 1) {
    print "Usage: $0 <log_file> [error_pattern]\n";
    print "Example: $0 /path/to/logfile.txt\n";
    print "Default error pattern: 'ERROR|error|Error|failed|Failed'\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_pattern = $ARGV[1] || 'ERROR|error|Error|failed|Failed';

# Check if log file exists
if (!-e $log_file) {
    print "Error: Log file '$log_file' does not exist!\n";
    exit 1;
}

# Open and read the log file
open(my $fh, '<', $log_file) or die "Cannot open log file '$log_file': $!";

my $line_number = 0;
my $error_count = 0;
my @error_lines = ();

print "Parsing log file: $log_file\n";
print "Looking for pattern: $error_pattern\n\n";

while (my $line = <$fh>) {
    $line_number++;
    chomp $line;
    
    # Check if the line contains the error pattern
    if ($line =~ /($error_pattern)/i) {
        $error_count++;
        push @error_lines, {
            line_num => $line_number,
            content => $line,
            match => $1
        };
        
        print "Line $line_number: $line\n";
    }
}

close($fh);

print "\n--- Summary ---\n";
print "Total errors found: $error_count\n";
print "Total lines processed: $line_number\n";

# Generate a random filename for the output
my $output_file = generate_random_filename();

# Write the results to the randomly named Perl file
open(my $out_fh, '>', $output_file) or die "Cannot create output file '$output_file': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# Error analysis results for log file: $log_file\n";
print $out_fh "# Generated on: " . localtime() . "\n\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";

print $out_fh "# Total errors found: $error_count\n";
print $out_fh "# Total lines processed: $line_number\n";
print $out_fh "# Error pattern used: $error_pattern\n\n";

print $out_fh "# Error details:\n";
print $out_fh "my \@errors = (\n";
foreach my $error (@error_lines) {
    print $out_fh "    {\n";
    print $out_fh "        line => $error->{line_num},\n";
    print $out_fh "        content => q{$error->{content}},\n";
    print $out_fh "        match => q{$error->{match}}\n";
    print $out_fh "    },\n";
}
print $out_fh ");\n\n";

print $out_fh "# Print error summary\n";
print $out_fh "print \"Log analysis results:\\n\";\n";
print $out_fh "print \"Total errors found: $error_count\\n\";\n";
print $out_fh "print \"Log file: $log_file\\n\";\n";
print $out_fh "print \"Error pattern: $error_pattern\\n\\n\";\n";
print $out_fh "foreach my \$error (\@errors) {\n";
print $out_fh "    print \"Line \$error->{line} - \$error->{match}: \$error->{content}\\n\";\n";
print $out_fh "}\n";

close($out_fh);

print "\nResults saved to: $output_file\n";
print "The file contains a Perl script with detailed error information.\n";