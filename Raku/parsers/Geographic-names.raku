use DSL::Entity::Geographics;

my @testCommands = (
'Atlanta',
'Atlanta, GA',
'Atlanta, GA, USA',
'Atlanta, Georgia, USA',
'Fort Lauderdale, FL',
'Fort Lauderdale Florida',
'Fort Lauderdale Florida United States of America',
'Chicago Florida',
'Miami Florida',
'Los Angeles',
'Los Angeles California',
'Los Angeles, CA, USA',
'las Vegas Nevada',
'Chicago United States',
'Atlanta United States'
);

my @targets = <Raku-System>;
my $exhaustive = False;
my $failure-count = 0;
my @results;
for @testCommands -> $c {
    #say "=" x 30;
    #say $c;
    for @targets -> $t {
        #say '-' x 30;
        #say $t;
        #say '-' x 30;
        my $start = now;
        my $res = entity-city-and-state-name($c, $t, :$exhaustive);
        if $! {
            @results.push('failure');
            $failure-count++ 
        }
        #say "Result: {$res.raku}";
        #say "time:", now - $start;
        #say $res;
    }
}

#say @results;
say (:$failure-count);