#!/usr/bin/env perl6

use ML::AssociationRuleLearning;
use Data::Reshapers;
use Data::Summarizers;

my @dsTitanic = get-titanic-dataset();
#records-summary(@dsTitanic);

#say @dsTitanic.pick(3);
#say @dsTitanic.map({ $_.values.List }).Array.raku;

my @freqSets1 = eclat(@dsTitanic.map({ $_.values.List }).Array, min-support => 171, min-number-of-items => 2, max-number-of-items => 6):counts;
my @freqSets2 = apriori(@dsTitanic, min-support => 200, min-number-of-items => 2, max-number-of-items => Inf):counts;

say '@freqSets1' => @freqSets1.elems;
say '@freqSets2' => @freqSets2.elems;
