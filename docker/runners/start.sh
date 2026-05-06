#!/bin/bash

cd /home/runner

./config.sh \
--url $REPO_URL \
--token $RUNNER_TOKEN \
--unattended \
--replace

./run.sh
