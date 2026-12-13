
## Main testing script

```text
In the directory "./scripts" create the shell script "multi-benchmark.sh" that:
1) Has the Command Line Interface arguments (CLI):
    * --implementation (--impl) that takes the values "rakudo", "rakupp", and "mutsu"
    * --number-of-times (-n) that takes an integers greater than 0, default 1
    * --output (-o) that takes an output file name, default "timings.json"
2) Runs and times each of the Raku scripts in the "./Raku" directory
3) Makes a JSON array of dictionaries each dictionary with keys "implementation", "computation-type", "script-name", "time"
    * The dictionary values correspond to the specified implementation and timings of the scripts
    * The value of "computation-type" corresponds scripts directory
    * For the script "./Raku/association-rules/Frequent-sets.raku" the value of "computation-type" is "association-rules"
4) Safes the JSON array in the specified output file    
```

```text
Ok. For the option --echo, true by default print out which script is timed.
```

```text
For each record add key/column "os" that has the value `raku -e 'say $*DISTRO'`.
```

```text
Make sure the script works on macOS 27+ with zsh. E.g. replace `mapfile` with appropriate command when working in macOS.
```

----

## Jupyter notebook with speed statistics

```text
In the directory "./docs" make the Jupyter notebook "Raku-implementations-speed-stats.ipynb" that:

- Ingests the macOS JSON files from the directory "./data"
- Joins them
- The joined data structure is an array of hashmaps, each hasmap with keys "implementation", "computation-type", and "time"&#x20;

* Makes corresponding statistics plots:
  - Bar-chart per "computation-type" and "implementation"
  - Polar-axis-plot in which each axis corresponds to "computation-type", the values are time, and the data groups are by "implementation"
```

---

## Docker file

```text
Make a Docker file that:
- Uses "rakudo-star:latest"
- Clones the repository "https://github.com/antononcube/Raku-Application-Benchmarks" in the home directory 
- Runs the scripts runs the scripts:
    - "~/Raku-Application-Benchmarks/scripts/mutsu-clone-and-install.sh"
    - "~/Raku-Application-Benchmarks/scripts/rakupp-clone-and-install.sh"
- Runs the package installation scripts:
    - "~/Raku-Application-Benchmarks/scripts/rakudo-package-installation.sh"
    - "~/Raku-Application-Benchmarks/scripts/rakupp-package-installation.sh"
    - "~/Raku-Application-Benchmarks/scripts/mutsu-package-installation.sh"
```