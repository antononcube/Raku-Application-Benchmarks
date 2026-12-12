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

## Benchmark description

The benchmark is done from the perspective of a ***research scientist*** *wanting* to use Raku for doing mathematics, data science, and machine learning.  

*..TBF...*

---

## Speed comparison data

### **On 2026-12-11**

*Time is given in seconds.*

<table border="1"><thead><tr><th>computation-type</th><th>script-name</th><th>rakudo</th><th>rakupp</th><th>mutsu</th></tr></thead><tbody><tr><td>association-rules</td><td>Frequent-sets</td><td>2.54</td><td>1.75</td><td>4.42</td></tr><tr><td>clustering</td><td>Find-clusters</td><td>7.91</td><td>12.67</td><td>32.45</td></tr><tr><td>data-ingestion</td><td>File-imports</td><td>1.01</td><td>0.71</td><td>1.97</td></tr><tr><td>graphs</td><td>Grid-graph-shortest-path</td><td>8.8</td><td>7.93</td><td>31.79</td></tr><tr><td>number-theory</td><td>Brute-force-expressions-search</td><td>35.2</td><td>0.27</td><td>5.5</td></tr><tr><td>numeric-word-forms</td><td>Armenian-number-parsing</td><td>3.16</td><td>0.3</td><td>1.35</td></tr><tr><td>numerical-integration</td><td>1D-integrals</td><td>5.31</td><td>2.34</td><td>8.99</td></tr><tr><td>numerical-integration</td><td>nD-integrals</td><td>1.5</td><td>0.42</td><td>1.97</td></tr><tr><td>parsers</td><td>Geographic-names</td><td>0.83</td><td>0.33</td><td>2.38</td></tr><tr><td>prefix-trees</td><td>Trie-creation</td><td>16.37</td><td>27.31</td><td>67.44</td></tr><tr><td>prefix-trees</td><td>Trie-creation-native</td><td>1.94</td><td>1.8</td><td>55.97</td></tr><tr><td>quantile-regression</td><td>Quantile-regression-fittings</td><td>8.02</td><td>3.19</td><td>19.91</td></tr><tr><td>recommender-systems</td><td>Classification</td><td>6.57</td><td>3.22</td><td>12.79</td></tr><tr><td>stoichiometry</td><td>Balance-chemical-equations</td><td>0.55</td><td>0.36</td><td>0.42</td></tr></tbody></table>

The radial-axis-plot is done with logarithm (`.log(10)`) of the time values:

![](docs/img/Log10-speed-polar-plot-2026-12-11-dark-mode.png)

---

[***Older benchmark results***](./docs/Older-benchmark-stats.md)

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