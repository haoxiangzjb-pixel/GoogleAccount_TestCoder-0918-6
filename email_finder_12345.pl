#!/usr/bin/perl
use strict;
use warnings;

# Function to find email addresses in a string using regex
sub find_emails {
    my $text = shift;
    my @emails;
    
    # Regular expression to match email addresses
    # This regex looks for: word@word.domain
    while ($text =~ /([a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,})/g) {
        push @emails, $1;
    }
    
    return @emails;
}

# Example usage
my $sample_text = 'Contact us at info@example.com or support@company.org. You can also reach john.doe+newsletter@gmail.com';

my @found_emails = find_emails($sample_text);

print "Found " . scalar(@found_emails) . " email(s):\n";
foreach my $email (@found_emails) {
    print "- $email\n";
}

# Example of reading from a file if provided as argument
if (@ARGV) {
    my $filename = $ARGV[0];
    open(my $fh, '<', $filename) or die "Could not open file '$filename': $!";
    my $content = do { local $/; <$fh> };
    close($fh);
    
    my @file_emails = find_emails($content);
    print "\nEmails found in file '$filename':\n";
    foreach my $email (@file_emails) {
        print "- $email\n";
    }
}