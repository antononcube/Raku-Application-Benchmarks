use v6.d;

use Math::Regressionizer;
use Math::Polynomial::Chebyshev;
use Data::Generators;
use Statistics::Distributions;

my @x-values = -3, -2.99 ... 3.0;
my @dist-data = @x-values».Num.map({
    [$_, exp( - $_ ** 2) + random-variate(NormalDistribution.new(0, 0.15 * sqrt(abs(1.5 - $_) / 1.5)))]
});

my @chebyshev-polynomials = (^10).map(-> $order { -> $x { chebyshev-t($order, $x / 3.1, method => 'trig') } });

#say "Number of Chebyshev polynomials {@chebyshev-polynomials.elems}";

my @probs = 0.1, 0.3, 0.5, 0.7, 0.9;

# say "Probabilities {@probs}";

# We use the plot in order to measure the evaluation of the regression quantiles over the data.
# Those regression quantiles are weighted sums of Chebyshev polynomials.

my $obj1 =
        Math::Regressionizer.new(@dist-data)
                .echo-data-summary()
                .quantile-regression-fit(@chebyshev-polynomials, :@probs)
        .plot(
                title => "Quantile Regression using Chebyshev polynomials",
                :4lineWidth,
                div-id => 'dist-data-fit-1'
                );

my $obj2 =
        Math::Regressionizer.new(@dist-data)
                .echo-data-summary()
                .quantile-regression(12, :@probs)
        .plot(
                title => "Quantile Regression using B-splines",
                :4lineWidth,
                div-id => 'dist-data-fit-2'
                )