#!/bin/bash

set -x

SERVICE="rov_streamer"

systemctl stop ${SERVICE}

# Absolute path to this script. /home/user/bin/foo.sh
SCRIPT=$(readlink -f $0)
# Absolute path this script is in. /home/user/bin
SCRIPTPATH=`dirname $SCRIPT`
REPO_ROOT=$(readlink -f ${SCRIPTPATH}/../)

USER=$(ls -la ${REPO_ROOT} | grep '\ \.$' | awk '{print $3}')

echo "Copying script and systemd service file..."
cp ${SERVICE}.service /etc/systemd/system/
sed -i "s:REPO_ROOT:${REPO_ROOT}:g" /etc/systemd/system/${SERVICE}.service
sed -i "s:USER:${USER}:g" /etc/systemd/system/${SERVICE}.service
echo "Done."

echo "Enabling and starting service..."
systemctl enable ${SERVICE}
systemctl start ${SERVICE}
echo "Done."


echo "Here comes the log..."
sleep 2
echo "Wait for it..."
sleep 3
echo "Wait for it...."
sleep 10
journalctl --unit=${SERVICE} -e -n50
