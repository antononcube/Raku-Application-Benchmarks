
use ML::Clustering;
use JSON::Fast;
#use Data::TypeSystem;

my @data = from-json(slurp('./resources/5000points-5clusters-3D.json'));

#say deduce-type(@data);

my %res =
        find-clusters(@data, 5,
                learning-parameter => 0.01,
                max-steps => 400,
                prop => 'All',
                distance-function => 'euclidean-distance');

#say %res;
