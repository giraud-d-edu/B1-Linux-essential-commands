LOGDIR="./logs"
LOGFILE="$LOGDIR/script.log"

mkdir -p "$LOGDIR"
exec >> "$LOGFILE" 2>&1
echo "$(date '+%Y-%m-%d %H:%M:%S') Début du script"