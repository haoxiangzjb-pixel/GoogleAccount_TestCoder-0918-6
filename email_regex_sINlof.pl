#!/usr/bin/perl
use strict;
use warnings;

# Sample text with email addresses
my $text = "Contact us at support\@example.com or sales\@company.org for more info. You can also reach admin\@test-site.net or info\@my-domain.co.uk";

# Find all email addresses using a proper regex in a while loop to capture full emails
my @emails = ();
while ($text =~ /(\w+(?:\.\w+)*@[\w\-]+(?:\.[\w\-]+)+)/g) {
    push @emails, $1;
}

print "Found email addresses:\n";
foreach my $email (@emails) {
    print "$email\n";
}

# Alternative approach - using a different regex pattern
my @alt_emails = ();
$text =~ /(\w+(?:\.\w+)*@[\w\-]+(?:\.[\w\-]+)+)/g;
@alt_emails = ($text =~ /(\w+(?:\.\w+)*@[\w\-]+(?:\.[\w\-]+)+)/g);

print "\nAlternative approach results:\n";
foreach my $email (@alt_emails) {
    print "$email\n";
}

# Final verification that our regex works properly
print "\nRegex used: /(\w+(?:\.\w+)*@[\w\-]+(?:\.[\w\-]+)+)/g\n";
print "This regex looks for:\n";
print "  - \w+ : One or more word characters at the start of the email\n";
print "  - (?:\.\w+)* : Optionally followed by dot and word characters (for names like first.last)\n";
print "  - @ : Literal @ symbol\n";
print "  - [\w\-]+ : One or more word characters or hyphens for the domain name\n";
print "  - (?:\.[\w\-]+)+ : One or more occurrences of . followed by word characters/hyphens (like .com, .co.uk)\n";