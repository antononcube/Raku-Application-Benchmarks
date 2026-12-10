#!/usr/bin/env raku
use v6.d;

use Math::NIntegrate;

my $precision-goal = 6;

my @two-d =
        ('x+y²',      -> $x, $y { $x + $y ** 2 },       ['x', 0, 3], ['y', 0, 5]),
        ('1/√(x+y)',  -> $x, $y { 1 / sqrt($x + $y) },  ['x', 0, 1], ['y', 0, 1]);

my @three-d =
        ('exp(-r²)',  -> $x, $y, $z { exp(-($x*$x + $y*$y + $z*$z)) }, ['x', 0, 1], ['y', 0, 1], ['z', 0, 1]),;

my %work =
        'monte-carlo' => { (|@two-d, |@three-d).map({ .[0] => nintegrate(.[1], |.[2..*], method => 'monte-carlo', :2precision-goal, :2accuracy-goal):pairs }) },
        'adaptive-monte-carlo' => { (|@two-d, |@three-d).map({ .[0] => nintegrate(.[1], |.[2..*], method => 'adaptive-monte-carlo', :2precision-goal, :2accuracy-goal):pairs }) },
        'double-exponential' => { (|@two-d, |@three-d).map({ .[0] => nintegrate(.[1], |.[2..*], method => 'double-exponential', :2max-recursion, :$precision-goal):pairs }) },
        'multidimensional-rule' => { (|@two-d, |@three-d).map({ .[0] => nintegrate(.[1], |.[2..*], method => 'multidimensional-rule', :$precision-goal):pairs }) },
        'cartesian-rule' => { (|@two-d, |@three-d).map({ .[0] => nintegrate(.[1], |.[2..*], method => ('global-adaptive', method => ('gauss-kronrod-rule', points => 5)), :$precision-goal):pairs }) },
        ;

sub benchmark-run(Str:D $method, Int $reps = 1) {
    die "Unknown method ⎡$method⎦." unless %work{$method}:exists;
    my @res;
    my $t0 = now;
    @res = %work{$method}().eager for ^$reps;
    my $ms = (now - $t0) * 1000;
    for @res -> $p {
        my %r = $p.value;
        say sprintf('%-10s integral=%.10g error=%.3g regions=%s',
                $p.key, %r<integral>.Num, %r<error>.Num, %r<region-count>);
    }
    say sprintf('TIME %.1f', $ms);
    return {results => @res, time => $ms}
}

sub MAIN(Str:D $method = 'monte-carlo, adaptive-monte-carlo, multidimensional-rule, cartesian-rule', Int $reps = 1) {
    my @methods = $method.split(/\s* ',' \s* | \s+/, :skip-empty)>>.trim;
    @methods.map({ benchmark-run($_, $reps) })
}
