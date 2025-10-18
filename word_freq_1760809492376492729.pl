#!/usr/bin/perl
use strict;
use warnings;

# Check if a filename was provided as an argument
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
    # Using regex to match words (sequences of letters, digits, and hyphens)
    my @words = $line =~ /\b[\w'-]+\b/g;
    
    # Count each word
    foreach my $word (@words) {
        # Remove leading/trailing punctuation and convert to lowercase
        $word =~ s/^[^a-zA-Z0-9'-]+|[^a-zA-Z0-9'-]+$//g;
        $word = lc($word);
        
        # Only count non-empty words
        if ($word) {
            $word_count{$word}++;
        }
    }
}

# Close the file handle
close($fh);

# Print the word frequencies in descending order
print "Word frequencies in '$filename':\n";
print "-------------------------------\n";

# Sort by frequency (descending) and then alphabetically for ties
foreach my $word (sort { $word_count{$b} <=> $word_count{$a} || $a cmp $b } keys %word_count) {
    printf "%-20s : %d\n", $word, $word_count{$word};
}

print "\nTotal unique words: " . scalar(keys %word_count) . "\n";
print "Total words: " . sum(values %word_count) . "\n";

# Helper function to calculate sum
sub sum {
    my $total = 0;
    $total += $_ for @_;
    return $total;
}