# Raku Application Benchmarks

Repository with scripts and statistics of benchmark results of Raku implementations over math and machine learning applications.

## Speed comparison data

**On 2026-12-10**

*Time is given in seconds.*

<table border="1"><thead><tr><th>computation-type</th><th>script-name</th><th>rakudo</th><th>rakupp</th><th>mutsu</th></tr></thead><tbody><tr><td>association-rules</td><td>Frequent-sets</td><td>2.33</td><td>1.87</td><td>4.42</td></tr><tr><td>clustering</td><td>Find-clusters</td><td>7.05</td><td>7.95</td><td>27.53</td></tr><tr><td>data-ingestion</td><td>Find-imports</td><td>1.17</td><td>0.58</td><td>1.78</td></tr><tr><td>number-theory</td><td>Brute-force-expressions-search</td><td>34.08</td><td>0.25</td><td>5.84</td></tr><tr><td>numeric-word-forms</td><td>Armenian-number-parsing</td><td>2.87</td><td>0.28</td><td>1.44</td></tr><tr><td>numerical-integration</td><td>1D-integrals</td><td>5.01</td><td>2.35</td><td>8.99</td></tr><tr><td>numerical-integration</td><td>nD-integrals</td><td>1.45</td><td>0.44</td><td>1.95</td></tr><tr><td>parsers</td><td>Geographic-names</td><td>0.63</td><td>0.24</td><td>2.36</td></tr><tr><td>prefix-trees</td><td>Trie-creation</td><td>16.3</td><td>28.09</td><td>66.98</td></tr><tr><td>prefix-trees</td><td>Trie-creation-native</td><td>1.82</td><td>1.78</td><td>53.83</td></tr><tr><td>quantile-regression</td><td>QRMon-over-distribution-data</td><td>7.77</td><td>3.2</td><td>19.74</td></tr><tr><td>stoichiometry</td><td>Balance-chemical-equations</td><td>0.45</td><td>0.34</td><td>0.41</td></tr></tbody></table>

The radial-axis-plot is done with logarithm (`.log(10)`) of the time values:

![](./docs/img/Log10-speed-polar-plot-dark-mode.png)