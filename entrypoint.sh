#!/bin/sh
set -eu
: "${SERVER_ID:?SERVER_ID required}"
: "${SECRET:?SECRET required}"
: "${WORKER_URL:?WORKER_URL required}"
mkdir -p /data
cat > /data/config.conf <<CONF
SERVER_ID="${SERVER_ID}"
SECRET="${SECRET}"
WORKER_URL="${WORKER_URL}"
NAME="Deployvera"
COLLECT_INTERVAL="2"
REPORT_INTERVAL="60"
CT_NODE="gd-ct-dualstack.ip.zstaticcdn.com"
CU_NODE="gd-cu-dualstack.ip.zstaticcdn.com"
CM_NODE="gd-cm-dualstack.ip.zstaticcdn.com"
BD_NODE=""
NODE_1=""
NODE_2=""
NODE_3=""
NODE_4=""
INTERFACE=""
RESET_DAY="1"
CONNECTION_MODE="${CONNECTION_MODE:-http}"
PING_MODE="tcp"
UA="cfsm"
AUTO_UPDATE="0"
UPDATE_PROXY=""
ACCOUNT_SCOPE="auto"
CONF
chmod 600 /data/config.conf
python3 /health.py &
/usr/local/bin/cf-probe run -config=/data/config.conf -debug=0 > /data/probe.log 2>&1 &
wait
