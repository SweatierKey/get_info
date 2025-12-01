#!usr/bin/env bash
set -euo pipefail

# print user
user="$USER"
echo "USER: $user"

# print hostname
hostname="$HOSTNAME"
echo "HOSTNAME: $hostname"

# print uname -a
uname_a="$(uname -a)"
echo "uname -a: $uname_a"

# print datetime
datetime="$(date -R)"
echo "Datetime: $datetime"

# print cpus
cpus="$(cat /proc/cpuinfo | grep cores -m 1 | cut -f 2 | tr -d ' :')"
echo "Cpus: $cpus"

# print ram
ram="$(free -h | awk '/^Mem:/ {print $2}')"
echo "Ram: $ram"

# print ram_usege
ram_usage="$(free | awk '/^Mem:/ {print $3/$2 * 100}')"
echo "Ram usage: $ram_usage"
