#!/bin/sh
exec > /tmp/juice.log 2>&1
SCRIPT_PATH=$(cd "$(dirname "$0")" && pwd)
. $SCRIPT_PATH/juice-init.sh

if [ -z "$SPANK__SLURM_SPANK_OPTION_juice_juice_pool" ]; then
    exit 0
fi

if [ -z "$SPANK__SLURM_SPANK_OPTION_juice_juice_num_gpus"]; then
    SPANK__SLURM_SPANK_OPTION_juice_juice_num_gpus="1";
fi

mkdir -p $JUICE_SESSIONS
$JUICE_CMD --no-banner --controller http://192.168.1.55:8080 --token $JUICE_TOKEN session request --no-version-check --export-session $JUICE_SESSIONS/job-$SLURM_JOBID.cfg --pool-ids $SPANK__SLURM_SPANK_OPTION_juice_juice_pool --num-gpus $SPANK__SLURM_SPANK_OPTION_juice_juice_num_gpus
RESULT=$?
exit $RESULT
