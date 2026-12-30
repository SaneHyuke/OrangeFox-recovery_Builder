#!/system/bin/sh
# Script de auto-restart do recovery daemon em caso de watchdog timeout
LOGTAG="FoxAutoRestart"
echo "[$LOGTAG] Iniciando monitoramento de watchdog do recovery..."
while true; do
  if ! pgrep -x "recovery" > /dev/null; then
    echo "[$LOGTAG] Daemon recovery reiniciando..."
    start recovery || /sbin/recovery &
  fi
  sleep 15
done
