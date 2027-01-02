#!/usr/bin/env perl
#

use v5.38;
use Test::More;

my @examples = (
    { in => "a",         out => "a"    },
    { in => "dig",       out => "d1g"  },
    { in => "internationalization", out => "i18n" },
    { in => "weekly",    out => "w4y"  },
    { in => "perl",      out => "p2l"  },
    { in => "challenge", out => "c7e"  },
);

is abbrev_len($_->{in}), $_->{out},
    "$_->{in} abrev $_->{out}"
    foreach @examples;

my @invalid = ('345', "can't", undef);
for my $i (@invalid) {
    eval { abbrev_len($i) };
    my $e = $@ // '';
    $i //= 'undef';
    ok ( $e =~ /\binvalid\b.*\bstring\b/,
	 "invalid param $i" );
}

done_testing;

sub abbrev_len($s) {
    if (not defined $s or 
        $s !~ /^[[:lower:]]*$/a
    ) {
        die "invalid input string for abbrev_len";
    }

    my $len_m2 = length($s) -2;
    return $len_m2 > 0 ? 
        $s =~ s/^(.).*(.)$/$1$len_m2$2/r : $s;
}

