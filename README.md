# Raku Application Benchmarks

Repository with scripts and statistics of benchmark results of Raku implementations over grammar-, mathematical-, and machine learning applications.

---

## How to run?

Clone this repository:

```sh
git clone https://github.com/antononcube/Raku-Application-Benchmarks.git
```

Make sure [Rakudo](https://rakubrew.org), [Rakupp](https://raku.online/install/), and [Mutsu](https://tokuhirom.github.io/mutsu/#install-section) are installed.

Install the Raku packages for the different implementations with the scripts:

```sh
./scripts/rakudo-package-installations.sh
./scripts/rakupp-package-installations.sh
./scripts/mutsu-package-installations.sh
```

Run the benchmarking script for a selected implementation with -- in the main directory of the cloned repository:

```sh
./scripts/multi-benchmark.sh --impl rakudo -o ./data/rakudo-macOS-timings-2026-12-11.json
```

Use one of the Jupyter notebooks to make plots with the benchmark statists:

- [Python](./docs/Raku-implementations-speed-stats-Python.ipynb)
- [Raku](./docs/Raku-implementations-speed-stats.ipynb)

**Remark:** For these Jupyter notebooks the corresponding Jupyter kernels have to be installed.

---

## Speed comparison data

### **On 2026-12-11**

*Time is given in seconds.*

<table border="1"><thead><tr><th>computation-type</th><th>script-name</th><th>rakudo</th><th>rakupp</th><th>mutsu</th></tr></thead><tbody><tr><td>association-rules</td><td>Frequent-sets</td><td>2.25</td><td>1.74</td><td>4.41</td></tr><tr><td>clustering</td><td>Find-clusters</td><td>7.88</td><td>6.79</td><td>19.51</td></tr><tr><td>data-ingestion</td><td>File-imports</td><td>1.1</td><td>0.58</td><td>1.93</td></tr><tr><td>graphs</td><td>Grid-graph-shortest-path</td><td>8.75</td><td>6.11</td><td>28.9</td></tr><tr><td>number-theory</td><td>Brute-force-expressions-search</td><td>36.87</td><td>0.25</td><td>5.38</td></tr><tr><td>numeric-word-forms</td><td>Armenian-number-parsing</td><td>3.38</td><td>0.22</td><td>0.95</td></tr><tr><td>numerical-integration</td><td>1D-integrals</td><td>5.57</td><td>2.17</td><td>8.37</td></tr><tr><td>numerical-integration</td><td>nD-integrals</td><td>2.37</td><td>0.48</td><td>2.09</td></tr><tr><td>parsers</td><td>Geographic-names</td><td>0.94</td><td>0.25</td><td>1.23</td></tr><tr><td>prefix-trees</td><td>Trie-creation</td><td>18.09</td><td>27.59</td><td>59.47</td></tr><tr><td>prefix-trees</td><td>Trie-creation-native</td><td>2.28</td><td>1.74</td><td>15.48</td></tr><tr><td>quantile-regression</td><td>Quantile-regression-fittings</td><td>11.55</td><td>3.24</td><td>13.56</td></tr><tr><td>recommender-systems</td><td>Classification</td><td>10.06</td><td>3.24</td><td>13.31</td></tr><tr><td>stoichiometry</td><td>Balance-chemical-equations</td><td>0.49</td><td>0.35</td><td>0.29</td></tr></tbody></table>

The radial-axis-plot is done with logarithm (`.log(10)`) of the time values:

![](docs/img/Log10-speed-polar-plot-2026-12-12-dark-mode.png)

---

[***Older benchmark results***](./docs/Older-benchmark-stats.md)

---

## Benchmark description

The benchmark is done from the perspective of a ***research scientist*** *wanting* to use Raku for doing mathematics, data science, and machine learning.

### Association rules learning

**Script:** [Frequent-sets.raku](./Raku/association-rules/Frequent-sets.raku)

**Why:** [Association Rule Learning (ARL)](https://en.wikipedia.org/wiki/Association_rule_learning) (aka "market basket analysis") 
is a true data mining method for finding quantifiable relationships in data. For example, for a given table of daily grocery store purchases can answer questions like:

> - Which groups of items are frequently bought together? (More than 1000 times or more 0.01%.)
> - What is the confidence that if peanut butter and jelly are purchased bread is also purchased?

**What:** Frequent sets found with both Apriori and Eclat algorithms are benchmarked using Titanic data.

### Clustering

**Script:** [Find-clusters.raku](./Raku/clustering/Find-clusters.raku)

**Why:** Clustering is a fundamental Machine Learning (ML) method. There are multiple clustering algorithms.
K-means is the basic one.

**What:** K-means of 1000 3D points is benchmarked.

### Data ingestion

**Script:** [File-imports.raku](./Raku/data-ingestion/File-imports.raku)

**Why:** Loading data from common interchange formats is a prerequisite for most data-science workflows.

**What:** The same collection of 5,000 three-dimensional points is imported from JSON and CSV files using `Data::Importers`.

### Graph

**Script:** [Grid-graph-shortest-path.raku](./Raku/graphs/Grid-graph-shortest-path.raku)

**Why:** Graph theory is both mathematical and computer-sciency. It provides algorithms for many applied mathematics problems.

**What:** Finding the shortest path between two nodes of a [grid graph](https://en.wikipedia.org/wiki/Lattice_graph). Here is a smaller grid-graph example:

```raku
use Graph;
use Graph::Classes;

my $g = Graph::Grid.new(10, 20);
$g.find-shortest-path('1_1', '8_12')
```
```
# [1_1 1_2 1_3 1_4 2_4 2_5 3_5 3_6 3_7 4_7 4_8 5_8 5_9 5_10 6_10 6_11 6_12 7_12 8_12]
```

### Number theory

**Script:** [Brute-force-expressions-search.raku](./Raku/number-theory/Brute-force-expressions-search.raku)

**Why:** Searching arithmetic expressions is a combinatorial task that combines candidate generation with repeated numerical evaluation.

**What:** A sample of expressions formed from ordered digits, concatenation, arithmetic operators, and factorials is evaluated; expressions whose values are within a requested tolerance of a target are reported. For example, the following expressions that evaluate to `2027` were found using that brute force search script:

```raku
use Math::NumberTheory;

#factor-integer(33782002323272)
sub postfix:<!>(UInt:D $n) { [*] 1..$n }
[ 
    1 * 2! * 3 / 4! * 5! * 67 + 8 + 9,
    12 * 3! * 4! + 5 * 6 * 7 + 89,
    1**2**3 /4 * 5! * 67 + 8 + 9,
    1 * 2! * 3 / 4! * 5! * 67 + 8 + 9,
    1 + 2**3! + 45*6*7 + 8 * 9,
    1 + 2 * (3 - 4 + 5! * 67 / 8 + 9),
    -1 + 2 * (3! * 45 + 6! + 7 + 8 + 9),
    98 + 76 +5 + 43 ** 2-1,
    98 * 7 + 6! + 5**4 - 3! + 2! * 1,
]
```
```
# [2027 2027 2027 2027 2027 2027 2027 2027 2027]
```

### Numeric word forms

**Script:** [Armenian-number-parsing.raku](./Raku/numeric-word-forms/Armenian-number-parsing.raku)

**Why:** Converting between numbers and natural-language forms is useful in multilingual data processing and exercises grammar-based parsing.

**What:** A collection of Armenian number phrases, spanning small values through billions, is parsed into numeric values with `Lingua::NumericWordForms`.

```raku
use Lingua::NumericWordForms;

[
    'three hundred and twenty eight', 
    'два милиона осемстотин и двадесет хиляди и четиридесет и седем', 
    'երկու հազար յոթանասուն-երկու'
]
==> from-numeric-word-form(:pairs)
```
```
# (english => 328 bulgarian => 2820047 armenian => 2072)
```

### Numerical integration

**Scripts:** [1D-integrals.raku](./Raku/numerical-integration/1D-integrals.raku) and [nD-integrals.raku](./Raku/numerical-integration/nD-integrals.raku)

**Why:** Numerical integration is a common scientific-computing operation with different accuracy and performance trade-offs among algorithms.

**What:** The benchmark evaluates one-dimensional polynomial, singular, improper, and trigonometric integrals with several quadrature rules, and two- and three-dimensional integrals with Monte Carlo, adaptive, and multidimensional methods.

```raku
use Math::NIntegrate;

nintegrate({ $^x.sqrt }, <x 0 10>, method => 'lobatto-kronrod-rule');
```
```
# 21.081851067810693
```

### Parsers

**Script:** [Geographic-names.raku](./Raku/parsers/Geographic-names.raku)

**Why:** Parsing semi-structured names is a routine data-cleaning task and tests grammar-based matching over ambiguous input.

**What:** City, state, and country-name variants are parsed with `DSL::Entity::Geographics`; the benchmark records unsuccessful parses across the input collection. 
Here is an example of messy geographical location spec (i.e. multi-word names without separating commas):

```raku
use DSL::Entity::Geographics;

entity-city-and-state-name('Fort Lauderdale Florida United States of America');
```
```
# United_States.Florida.Fort_Lauderdale
```

### Prefix trees (tries-with-frequencies)

**Scripts:** [Trie-creation.raku](./Raku/prefix-trees/Trie-creation.raku) and [Trie-creation-native.raku](./Raku/prefix-trees/Trie-creation-native.raku)

**Why:** Tries are useful for prefix lookup, tokenization, and frequency-based text analysis; their construction highlights both allocation and character-processing costs.

**What:** Tries are built from progressively larger samples of the system word list using the pure-Raku and native implementations of `ML::TriesWithFrequencies`.


```raku
use ML::TriesWithFrequencies;

my @words = <bar barman bask bell best>;

# Make a trie, shrink it, and print it
trie-create-by-split( @words ).shrink.form
```
```
# TRIEROOT => 5
# └─b => 5
#   ├─a => 3
#   │ ├─r => 2
#   │ │ └─man => 1
#   │ └─sk => 1
#   └─e => 2
#     ├─ll => 1
#     └─st => 1
```

### Quantile regression

**Script:** [Quantile-regression-fittings.raku](./Raku/quantile-regression/Quantile-regression-fittings.raku)

**Why:** Quantile regression describes the conditional distribution of a response, rather than only its mean, and is useful for noisy scientific data.

**What:** Multiple quantiles are fitted to synthetic heteroscedastic data using Chebyshev-polynomial and B-spline bases with `Math::Regressionizer`.

### Recommender systems

**Script:** [Classification.raku](./Raku/recommender-systems/Classification.raku)

**Why:** Recommender-style sparse-matrix methods can also support nearest-neighbor classification from categorical profiles.

**What:** A sparse matrix recommender is built from the Titanic data set and used to predict passenger survival for one profile and a sample of 100 profiles.

### Stoichiometry

**Why:** Balancing chemical equations is often taught in chemistry classes to be done by trial and error.
(Solving a linear [Diophantine equation](https://en.wikipedia.org/wiki/Diophantine_equation).)
A chemical equations balancer (i) can compute molecular masses, (ii) can parse chemical formulas, and (iii) can solve linear systems of equations.

**What:** Each equation of a collection of non-balanced chemical equations is balanced. The balancing coefficients are found using the package "Chemistry::Stoichiometry", [AAp1]. The equation balancing process includes parsing of the chemical formulas and solving linear system of equations. For example:

```raku
use Chemistry::Stoichiometry;

# A classic redox (oxidation-reduction) titration reaction used in analytical chemistry 
# to measure the concentration of an oxidizing agent, a process known as iodometry.
balance-chemical-equation('K2Cr2O7 + H2SO4 + KI = K2SO4 + Cr2(SO4)3 + I2 + H2O')
```
```
# [7*H2SO4 + 1*K2Cr2O7 + 6*KI -> 1*Cr2(SO4)3 + 7*H2O + 3*I2 + 4*K2SO4]
```


----

## References

### Articles, blog posts

[AS1] Andrew Shitov, ["Day 6 — Raku beyond Roast: what is enough?"](https://raku-advent.blog/2026/12/06/day-6-raku-beyond-roast-what-is-enough/), (2026), [Raku Advent Calendar at WordPress](https://raku-advent.blog).

[AS2] Andrew Shitov, ["Day 9 — Raku++ 101: What, Why and How"](https://raku-advent.blog/2026/12/09/day-9-raku-101-what-why-and-how/), (2026), [Raku Advent Calendar at WordPress](https://raku-advent.blog).

[AA1] Anton Antonov, ["Day 2 – Doing Data Science with Raku"](https://raku-advent.blog/2025/12/02/day-2-doing-data-science-with-raku/), (2025), [Raku Advent Calendar at WordPress](https://raku-advent.blog).

[TM1] Tokuhiro Matsuno, ["Day 12 — mutsu 1.0: Raku, implemented in Rust"](https://raku-advent.blog/2026/12/12/day-12-mutsu-1-0-raku-implemented-in-rust/), (2026),  [Raku Advent Calendar at WordPress](https://raku-advent.blog).

### Packages 

[AAp1] Anton Antonov, [Chemistry::Stoichiometry, Raku package](https://github.com/antononcube/Raku-Chemistry-Stoichiometry), (2021-2026), [GitHub/antononcube](https://github.com/antononcube).

[AAp2] Anton Antonov, [DSL::Entity::Geographics, Raku package](https://github.com/antononcube/Raku-DSL-Entity-Geographics), (2021-2026), [GitHub/antononcube](https://github.com/antononcube).

[AAp3] Anton Antonov, [Graph, Raku package](https://github.com/antononcube/Raku-Graph), (2024-2026), [GitHub/antononcube](https://github.com/antononcube).

[AAp4] Anton Antonov, [JavaScript::D3, Raku package](https://github.com/antononcube/Raku-JavaScript-D3), (2021-2026), [GitHub/antononcube](https://github.com/antononcube).

[AAp5] Anton Antonov, [Lingua::NumericWordForms, Raku package](https://github.com/antononcube/Raku-Lingua-NumericWordForms), (2021-2025), [GitHub/antononcube](https://github.com/antononcube).

[AAp6] Anton Antonov, [ML::AssociationRuleLearning, Raku package](https://github.com/antononcube/Raku-ML-AssociationRuleLearning), (2022-2026), [GitHub/antononcube](https://github.com/antononcube).

[AAp7] Anton Antonov, [ML::Clustering, Raku package](https://github.com/antononcube/Raku-ML-Clustering), (2022-2026), [GitHub/antononcube](https://github.com/antononcube).

[AAp8] Anton Antonov, [ML::SparseMatrixRecommender, Raku package](https://github.com/antononcube/Raku-ML-SparseMatrixRecommender), (2025-2026), [GitHub/antononcube](https://github.com/antononcube).

[AAp9] Anton Antonov, [ML::TriesWithFrequencies, Raku package](https://github.com/antononcube/Raku-ML-TriesWithFrequencies), (2021-2026), [GitHub/antononcube](https://github.com/antononcube).

[AAp10] Anton Antonov, [ML::TriesWithFrequencies::Native, Raku package](https://github.com/antononcube/Raku-ML-TriesWithFrequencies-Native), (2026), [GitHub/antononcube](https://github.com/antononcube).

[AAp11] Anton Antonov, [Math::NIntegrate, Raku package](https://github.com/antononcube/Raku-Math-NIntegrate), (2026), [GitHub/antononcube](https://github.com/antononcube).

[AAp12] Anton Antonov, [Math::NumberTheory, Raku package](https://github.com/antononcube/Raku-Math-NumberTheory), (2025-2026), [GitHub/antononcube](https://github.com/antononcube).

[AAp12] Anton Antonov, [Math::Regressionizer, Raku package](https://github.com/antononcube/Raku-Math-Regressionizer), (2026), [GitHub/antononcube](https://github.com/antononcube).
