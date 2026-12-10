#!/usr/bin/env raku
use v6.d;

use Math::NIntegrate;

my $precision-goal = 6;

my @one-d =
        ('x²',        -> $x { $x ** 2 },       ['x', 0, 1]),
        ('1/√x',      -> $x { $x ?? 1 / sqrt($x) !! 0 },  ['x', 0, 2]),
        ('exp(-x²)',  -> $x { exp(-$x ** 2) }, ['x', 0, Inf]),
        ('sin²x',     -> $x { sin($x) ** 2 },  ['x', 0, 10]);


my %work =
        'gauss-kronrod' => { @one-d.map({ .[0] => nintegrate(.[1], .[2], method => 'gauss-kronrod-rule', :$precision-goal):pairs }) },
        'lobatto-kronrod' => { @one-d.map({ .[0] => nintegrate(.[1], .[2], method => 'lobatto-kronrod-rule', :$precision-goal):pairs }) },
        'clenshaw-curtis' => { @one-d.map({ .[0] => nintegrate(.[1], .[2], method => 'clenshaw-curtis-rule', :$precision-goal):pairs }) },
        'trapezoidal' => { @one-d.map({ .[0] => nintegrate(.[1], .[2], method => 'trapezoidal-rule'):pairs }) },
        'gauss-kronrod-rat' => { @one-d[0,1].map({ .[0] => nintegrate(.[1], .[2], method => 'gauss-kronrod-rule', working-precision => Rat, :$precision-goal):pairs }) },
        'lobatto-kronrod-rat' => { @one-d[0,1].map({ .[0] => nintegrate(.[1], .[2], method => 'lobatto-kronrod-rule', working-precision => Rat, :$precision-goal):pairs }) },
        'clenshaw-curtis-rat' => { @one-d[0,1].map({ .[0] => nintegrate(.[1], .[2], method => 'clenshaw-curtis-rule', working-precision => Rat, :$precision-goal):pairs }) },
        'trapezoidal-rat' => { @one-d[0,1].map({ .[0] => nintegrate(.[1], .[2], method => 'trapezoidal-rule', working-precision => Rat, :$precision-goal):pairs }) };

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

sub MAIN(Str:D $method = 'clenshaw-curtis, gauss-kronrod, lobatto-kronrod, trapezoidal', Int $reps = 1) {
    my @methods = $method.split(/\s* ',' \s* | \s+/, :skip-empty)>>.trim;
    @methods.map({ benchmark-run($_, $reps) })
}
