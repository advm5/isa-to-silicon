awk -F: '
  # Process the first file (-O0)
  ARGIND==1 {
    if (prev_name) size1[prev_name] = $1 - prev_line
    prev_line = $1; prev_name = gensub(/^[0-9a-fA-F]+ /, "", "g", $2)
    next
  }
  # Finish the last function of the first file
  ENDFILE { if (prev_name) size1[prev_name] = "end"; prev_line = 0; prev_name = "" }
  # Process the second file (-O2)
  ARGIND==2 {
    if (prev_name) size2[prev_name] = $1 - prev_line
    prev_line = $1; prev_name = gensub(/^[0-9a-fA-F]+ /, "", "g", $2)
    next
  }
  # Print the comparison results at the end
  END {
    if (prev_name) size2[prev_name] = "end"
    printf "%-30s | %-10s | %-10s\n", "FUNCTION NAME", "-O0 LINES", "-O2 LINES"
    print "------------------------------------------------------------"
total = 0
    for (f in size1) {
      if (f in size2 && size1[f] != size2[f]) {
total = total + (size1[f]-size2[f])
        printf "%-30s | %-10s | %-10s\n", f, size1[f], size2[f]
      }
    }
printf "Total: %-10s\n", total
  }
' <(grep -n "^[0-9a-fA-F]* <.*>:" matmul_O0.s) <(grep -n "^[0-9a-fA-F]* <.*>:" matmul_O2.s)
