today_date=$(raku -e 'say Date.today.Str') || die "could not determine the today's date"

echo '---==RAKUDO==---'
./scripts/multi-benchmark.sh --impl rakudo -o "./data/rakudo-macOS-timings-$today_date.json"
echo '---==RAKUPP==---'
./scripts/multi-benchmark.sh --impl rakupp -o "./data/rakupp-macOS-timings-$today_date.json"
echo '---==MUTSU==---'
./scripts/multi-benchmark.sh --impl mutsu -o "./data/mutsu-macOS-timings-$today_date.json"