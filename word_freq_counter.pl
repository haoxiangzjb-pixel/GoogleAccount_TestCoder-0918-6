#!/usr/bin/perl
use strict;
use warnings;

# Check if a filename is provided as an argument
if (@ARGV != 1) {
    print "Usage: $0 <filename>\n";
    exit 1;
}

my $filename = $ARGV[0];

# Check if the file exists
unless (-e $filename) {
    print "Error: File '$filename' does not exist.\n";
    exit 1;
}

# Open the file for reading
open(my $fh, '<', $filename) or die "Could not open file '$filename': $!";

# Hash to store word frequencies
my %word_count;

# Read the file line by line
while (my $line = <$fh>) {
    # Convert to lowercase and split into words
    # This regex considers words as sequences of alphanumeric characters and apostrophes
    my @words = map { s/^[^a-zA-Z0-9']|[^a-zA-Z0-9']$//g; $_ } split(/\s+/, lc($line));
    
    # Count each word
    foreach my $word (@words) {
        # Remove leading/trailing non-alphanumeric characters (except apostrophes in the middle)
        $word =~ s/^[^a-zA-Z0-9']+|[^a-zA-Z0-9']+$//g;
        
        # Only count non-empty words
        if ($word) {
            $word_count{$word}++;
        }
    }
}

close($fh);

# Print the word frequencies in descending order of frequency
print "Word frequencies in '$filename':\n";
print "-" x 40 . "\n";

# Sort by frequency (descending) and then alphabetically for ties
for my $word (sort { $word_count{$b} <=> $word_count{$a} || $a cmp $b } keys %word_count) {
    printf "%-20s : %d\n", $word, $word_count{$word};
}

print "\nTotal unique words: " . scalar(keys %word_count) . "\n";
print "Total words: " . sum(values %word_count) . "\n";

# Helper function to sum values
sub sum {
    my $total = 0;
    $total += $_ for @_;
    return $total;
}