#!/bin/bash

set -x

# Absolute path to this script. /home/user/bin/foo.sh
SCRIPT=$(readlink -f $0)
# Absolute path this script is in. /home/user/bin
SCRIPTPATH=`dirname $SCRIPT`
REPO_ROOT=$(readlink -f ${SCRIPTPATH}/../)

pushd ${REPO_ROOT}
python -m venv venv_rov
sed 's/include-system-site-packages = false/include-system-site-packages = true/' -i venv_rov/pyvenv.cfg

source venv_rov/bin/activate
pip install flask
deactivate

sudo apt install python3-picamera2 --no-install-recommends
