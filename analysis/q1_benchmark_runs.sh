#!/usr/bin/env bash
set -euo pipefail
DB=${DB:-cs6550a6}
Q="SELECT instructor.name, count(*) as no_of_students FROM instructor INNER JOIN teaches ON instructor.ID = teaches.ID INNER JOIN course ON teaches.course_id = course.course_id INNER JOIN takes ON course.course_id = takes.course_id GROUP BY instructor.name ORDER BY no_of_students DESC;"

run_case(){
  local label="$1"
  local outfile="$2"
  echo "run,execution_time_ms" > "$outfile"
  for i in $(seq 1 15); do
    t=$(sudo -u postgres psql -d "$DB" -X -A -t -c "EXPLAIN (ANALYZE, BUFFERS) $Q" | awk -F'Execution Time: ' '/Execution Time:/{print $2}' | sed 's/ ms//')
    echo "$i,$t" >> "$outfile"
  done
  awk -F, 'NR>1{sum+=$2; if(min==""||$2<min)min=$2; if(max==""||$2>max)max=$2} END{printf "%s avg=%.3f min=%.3f max=%.3f\n", lbl, sum/(NR-1), min, max}' lbl="$label" "$outfile"
}

sudo -u postgres psql -d "$DB" -v ON_ERROR_STOP=1 -c "DROP INDEX IF EXISTS idx_instructor_name_nonclustered; ANALYZE;" >/dev/null
run_case "without_index" "analysis/q1_benchmark_without_index.csv"

sudo -u postgres psql -d "$DB" -v ON_ERROR_STOP=1 -c "CREATE INDEX idx_instructor_name_nonclustered ON instructor(name); ANALYZE instructor;" >/dev/null
run_case "with_index" "analysis/q1_benchmark_with_index.csv"
