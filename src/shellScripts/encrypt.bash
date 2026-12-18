#!/bin/bash

# foreach files in each subdirectories encrypt the files

set -e

read -rsp "Password: " password
echo

find . -type f -name '*' -print0 |
while IFS= read -r -d '' file; do
    echo "File --> " $file
    printf '%s\n%s\n' "$password" "$password" | bcrypt "$file"
done

