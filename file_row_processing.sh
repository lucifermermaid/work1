#!/bin/bash
set -e

input_text=mobydick.txt
rows_file=rows.txt
output_file=post_processing_file.txt

> "$output_file"
count=0

while read -r row_num; do
    [ -z "$row_num" ] && continue
    line=$(sed -n "${row_num}p" "$input_text")
    echo "$line"
    echo "$line" >> "$output_file"
    count=$((count + 1))
done < "$rows_file"

echo "处理行数：$count"
