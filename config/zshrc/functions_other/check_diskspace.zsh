check_diskspace()
{
  {
    printf "# Filesystem Space Report\n\n"
    printf "| Filesystem | Total | Used | Free | Free %% |\n"
    printf "| --- | --- | --- | --- | --- |\n"

    df -h -x tmpfs -x devtmpfs -x squashfs -x proc -x sysfs |
      tail -n +2 |
      while read -r fs size used avail use mounted; do
        percent_used=${use%\%}
        percent_free=$((100 - percent_used))
        printf "| %s | %s | %s | %s | %s%% |\n" "$mounted" "$size" "$used" "$avail" "$percent_free"
      done
  } | glow -
}
