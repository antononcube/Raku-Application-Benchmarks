
## Main testing script

```text
In the directory "./scripts" create the shell script "multi-benchmark.sh" that:
1) Has the Command Line Interface arguments (CLI):
    * --implementation (--impl) that takes the values "rakudo", "rakupp", and "mutsu"
    * --number-of-times (-n) that takes an integers greater than 0, default 1
    * --ouput (-o) that takes an output file name, defult "timings.json"
2) Runs and times each of the Raku scripts in the "./Raku" direcory
3) Makes a JSON array of dictionaries each dictionary with keys "implementation", "computation-type", "script-name", "time"
    * The dictionary values correspond to the specified implmentation and timings of the scripts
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