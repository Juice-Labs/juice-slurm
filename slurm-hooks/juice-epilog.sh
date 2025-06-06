#!/bin/sh
SCRIPT_PATH=$(cd "$(dirname "$0")" && pwd)
. $SCRIPT_PATH/juice-init.sh

if [ -z "$SPANK__SLURM_SPANK_OPTION_juice_juice_pool" ]; then
    exit 0
fi

$JUICE_CMD --no-banner --controller http://192.168.1.55:8080 --token $JUICE_TOKEN session release --import-session $JUICE_SESSIONS/job-$SLURM_JOBID.cfg
rm -f $JUICE_SESSIONS/job-$SLURM_JOBID.cfg

exit 0