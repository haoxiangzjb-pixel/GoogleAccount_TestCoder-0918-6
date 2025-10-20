#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing email addresses
my $text = "Please contact us at support\@example.com or sales\@company.org for more information. You can also reach john.doe\@test-domain.co.uk for technical queries.";

# Find all email addresses using a regex
# Using a more appropriate regex for email addresses
# This regex matches:
# - One or more word characters, dots, or hyphens before @
# - @ symbol
# - One or more word characters, dots, or hyphens for the domain
my @emails = $text =~ /[\w\.\-]+@[\w\-\.]+/g;

print "Found email addresses:\n";
foreach my $email (@emails) {
    print "  $email\n";
}

# Save found emails to a file
my $output_file = "found_emails_" . int(rand(10000)) . ".txt";
open(my $fh, '>', $output_file) or die "Could not open file '$output_file' $!";
foreach my $email (@emails) {
    print $fh "$email\n";
}
close($fh);

print "\nEmail addresses saved to: $output_file\n";