#!/usr/bin/env raku
use v6.d;

use Graph;
use Graph::Classes;

my $echo = False;

my $tstart = now;
my $graph = Graph::Grid.new(200, 200);
my $tend = now;
say "Time to generate: {$tend - $tstart}" if $echo;

say $graph  if $echo;

my $method = 'a-star';
my $tstart2 = now;
my @res = $graph.find-shortest-path('8_8', '188_188', :$method);
my $tend2 = now;
say "Time to find shortest path: {$tend2 - $tstart2}" if $echo;
say "Length: {@res.elems}" if $echo;
say @res if $echo;