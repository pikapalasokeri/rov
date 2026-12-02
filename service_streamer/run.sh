set -x

echo $0

# Absolute path to this script. /home/user/bin/foo.sh
SCRIPT=$(readlink -f $0)
# Absolute path this script is in. /home/user/bin
SCRIPTPATH=`dirname $SCRIPT`
REPO_ROOT=$(readlink -f ${SCRIPTPATH}/../)

pushd ${REPO_ROOT}

source venv_rov/bin/activate
python streamer.py

popd
