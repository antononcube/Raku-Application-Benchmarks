# Obtain packages used in the benchmark scripts

my @files = dir($*CWD.add(<. Raku>)).map({ dir($_) }).flat;
my @packages = @files.map({ $_.slurp.lines.grep({ $_.starts-with('use ') && !$_.contains('v6.') }) }).flat.sort.unique;

.say for @packages.map({ "zef install {$_.subst(/'use ' | ';'/, :g)} --/test" });