#!/usr/bin/env bash
# Benchmark every .raku file in Raku/<computation-type>/.

set -euo pipefail

usage() {
    cat <<'EOF'
Usage: multi-benchmark.sh --implementation IMPLEMENTATION [options]

Run every Raku benchmark and save its mean elapsed time as JSON.

Required:
  --implementation, --impl IMPLEMENTATION
                              One of: rakudo, rakupp, mutsu

Options:
  --number-of-times, -n COUNT Number of runs per script (default: 1)
  --ouput, --output, -o FILE  JSON output file (default: timings.json)
  --echo BOOLEAN              Print each script as it is timed (default: true)
  --help, -h                  Show this help text

The "time" value is the mean wall-clock time in seconds over COUNT runs.
EOF
}

die() {
    printf 'Error: %s\n' "$*" >&2
    exit 1
}

json_escape() {
    local value=$1
    value=${value//\\/\\\\}
    value=${value//\"/\\\"}
    value=${value//$'\n'/\\n}
    value=${value//$'\r'/\\r}
    value=${value//$'\t'/\\t}
    printf '%s' "$value"
}

implementation=''
number_of_times=1
output='timings.json'
echo_scripts=true

while (($#)); do
    case $1 in
        --implementation|--impl)
            (($# >= 2)) || die "$1 requires a value"
            implementation=$2
            shift 2
            ;;
        --number-of-times|-n)
            (($# >= 2)) || die "$1 requires a value"
            number_of_times=$2
            shift 2
            ;;
        --ouput|--output|-o)
            (($# >= 2)) || die "$1 requires a value"
            output=$2
            shift 2
            ;;
        --echo)
            (($# >= 2)) || die "$1 requires a value (true or false)"
            echo_scripts=$2
            shift 2
            ;;
        --help|-h)
            usage
            exit 0
            ;;
        *)
            die "unknown option: $1"
            ;;
    esac
done

case $implementation in
    rakudo|rakupp|mutsu) ;;
    '') die '--implementation/--impl is required' ;;
    *) die "unsupported implementation: $implementation (use rakudo, rakupp, or mutsu)" ;;
esac

[[ $number_of_times =~ ^[1-9][0-9]*$ ]] || die '--number-of-times must be an integer greater than 0'
[[ $echo_scripts == true || $echo_scripts == false ]] || die '--echo must be true or false'
command -v "$implementation" >/dev/null 2>&1 || die "'$implementation' is not available on PATH"
command -v raku >/dev/null 2>&1 || die "'raku' is required to determine the operating system"
operating_system=$(raku -e 'say $*DISTRO') || die 'could not determine the operating system'

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
repo_dir=$(cd -- "$script_dir/.." && pwd)
raku_dir="$repo_dir/Raku"
[[ -d $raku_dir ]] || die "Raku directory not found: $raku_dir"

output_dir=$(dirname -- "$output")
[[ -d $output_dir ]] || die "output directory does not exist: $output_dir"
temporary_output=$(mktemp "${output}.tmp.XXXXXX") || die 'could not create temporary output file'
trap 'rm -f -- "$temporary_output"' EXIT

mapfile -d '' scripts < <(find "$raku_dir" -type f -name '*.raku' -print0 | sort -z)
((${#scripts[@]})) || die "no .raku scripts found under $raku_dir"

printf '[\n' > "$temporary_output"
first_entry=1

for script in "${scripts[@]}"; do
    relative_path=${script#"$raku_dir/"}
    computation_type=${relative_path%%/*}
    script_name=${relative_path#*/}
    total_time=0

    if [[ $echo_scripts == true ]]; then
        printf 'Timing %s\n' "$relative_path"
    fi

    for ((run = 1; run <= number_of_times; run++)); do
        start_time=$EPOCHREALTIME
        "$implementation" "$script" >/dev/null
        end_time=$EPOCHREALTIME
        elapsed=$(awk -v start="$start_time" -v end="$end_time" 'BEGIN { printf "%.6f", end - start }')
        total_time=$(awk -v total="$total_time" -v elapsed="$elapsed" 'BEGIN { printf "%.6f", total + elapsed }')
    done

    mean_time=$(awk -v total="$total_time" -v count="$number_of_times" 'BEGIN { printf "%.6f", total / count }')
    ((first_entry)) || printf ',\n' >> "$temporary_output"
    printf '  {"implementation":"%s","os":"%s","computation-type":"%s","script-name":"%s","time":%s}' \
        "$(json_escape "$implementation")" \
        "$(json_escape "$operating_system")" \
        "$(json_escape "$computation_type")" \
        "$(json_escape "$script_name")" \
        "$mean_time" >> "$temporary_output"
    first_entry=0
done

printf '\n]\n' >> "$temporary_output"
mv -- "$temporary_output" "$output"
trap - EXIT
printf 'Saved timings for %d scripts to %s\n' "${#scripts[@]}" "$output"
