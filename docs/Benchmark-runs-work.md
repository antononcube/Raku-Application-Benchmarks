# Benchmark runs

## Introduction

----

## Number theory

### Brute force arithmetic expressions search

**Task:** Find expressions of ordered digits (e.g. `1, ..., 9`) with arithmetic-, factorial-, and 
concatenation operations between the digits that give a certain given number.

```shell
time raku ../Raku/number-theory/Brute-force-expressions-search.raku 1013 --digits=3456789 --sample-size=100000 --degree=1 --tolerance=0.2
```

```shell
time rakupp ../Raku/number-theory/Brute-force-expressions-search.raku 1013 --digits=3456789 --sample-size=100000 --degree=1 --tolerance=0.2
```

```shell
time mutsu ../Raku/number-theory/Brute-force-expressions-search.raku 1013 --digits=3456789 --sample-size=100000 --degree=1 --tolerance=0.2
```


