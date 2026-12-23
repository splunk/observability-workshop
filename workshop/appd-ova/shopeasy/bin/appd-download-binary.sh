#!/bin/bash
#
# Originally written by James Barfield.
#
# 20250401 - eli.rodriguez@appdynamics.com - Converted to use the new v2 downloadfile api and added more agents/components to download than original 
# 20261104 - riesgo@cisco.com - changed eum match filetype.
#

current_dir=$(pwd)
script_dir=$(dirname $0)

if [ $script_dir = '.' ]
then
  script_dir="$current_dir"
fi

function showValidComponents () {
    echo "Valid Components names:"
    echo "    enterpriseconsole or ec            - Enterprise Console Linux"
    echo "    db                                 - Database Agent"
    echo "    eum                                - EUM server"
    echo "    machineagent or ma                 - MachineAgent Linux Bundle"
    echo "    javaagent or agent                 - JavaAgent JDK8+ version"
    echo "    webserver                          - Apache Linux version"
    echo "    netviz                             - Netviz Linux version"
    echo "    php                                - PHP Latest Linux version"
    echo "    python                             - Python Latest 64bit Linux version"
    echo "    python-alpine                      - Python Latest Alpine 64bit Linux version"
    echo "    go                                 - GoLang SDK, but his has ben deprecated"
    echo "    synthetics                         - Synthetics Server Linux"
    echo "    synthetics-agent-web or psa        - Private Synthetics Agent for Web monitoring"
    echo "    synthetics-agent-api               - Private Synthetics Agent for API monitoring"
    echo "    nodejs                             - NodeJS Latest Linux version"
    echo "    nodejs-alpine                      - NodeJS Latest Alpine Linux version"
    echo "    dotnet-linux                       - DotNet Core Latest Linux 64bit version"
    echo "    dotnet or .net                     - Windows .NET agent"
    echo "    smartagent or sa                   - Smart Agent Linux"
    echo "    cluster-agent or ca                - Cluster Agent Linux (RHEL)"
    echo "    cluster-agent-alpine or ca-alpine  - Cluster Agent Alpine Linux (AMD64)"
}


function isVersionGreater()
{
    V1=`printf "%09d%09d%09d%09d" ${1//./ }`
    V2=`printf "%09d%09d%09d%09d" ${2//./ }`

    if [[ "$V1" > "$V2" ]]; then
      echo "1"
    else
      echo "0"
    fi
}

while [ $# -gt 0 ]; do

  PARAM="${1,,}"
  if [ "$PARAM" = "-listonly" ]; then
    LISTONLY=true
  elif [[ "$PARAM" == -minversion=* ]]; then
    MIN_VERSION="${PARAM#*=}"
  elif [[ "$PARAM" == -version=* ]]; then
    VERSION="${PARAM#*=}"
  else
    COMPONENT=$PARAM
  fi
  shift

done

# Usage
if [ "x${COMPONENT}" = "x" ]; then
    echo
    echo "Usage: component [-listonly] [-minversion=] [-version=]"
    echo "ERROR: component is required"
    echo ""
    showValidComponents
  exit 1
fi

echo "Component: $COMPONENT"

FILETYPE=""
OS=""
AGENTTYPE=""

#
# Download options
#
if [ "$COMPONENT" = "enterpriseconsole" -o "$COMPONENT" = "ec" ]; then
    AGENTTYPE="enterprise-console"
    FILETYPE="enterprise-console"
	OS=linux

elif [ "$COMPONENT" = "db" ]; then
    AGENTTYPE="db"
    FILETYPE="db-agent"

elif [ "$COMPONENT" = "eum" ]; then
    AGENTTYPE="eum"
    FILETYPE="euem-processor"
	OS=linux

elif [ "$COMPONENT" = "machineagent" -o "$COMPONENT" = "ma" ]; then
    AGENTTYPE="machine"
    FILETYPE="machine-bundle"
	OS=linux
    #RENAME_TO="MachineAgent.zip"

elif [ "$COMPONENT" = "agent" -o "$COMPONENT" = "javaagent" ]; then
    AGENTTYPE=java
    FILETYPE="java-jdk8"
    #RENAME_TO="AppServerAgent.zip"
    EXTENSION=zip

elif [ "$COMPONENT" = "dotnet" -o "$COMPONENT" = ".net" ]; then
	echo -e "\nINFO: Downloading windows version, if you want linux dotnetcore, use dotnet-linux\n"
    AGENTTYPE="dotnet"
    OS=windows
	BIT=64

elif [ "$COMPONENT" = "webserver" ]; then
    AGENTTYPE="webserver"
    OS=linux
    BIT=64

elif [ "$COMPONENT" = "netviz" ]; then
    AGENTTYPE="netviz"
    FILETYPE=netviz-linux
	OS=linux

elif [ "$COMPONENT" = "php" ]; then
    AGENTTYPE="php"
    FILETYPE="php-tar"
	OS=linux

elif [ "$COMPONENT" = "python" ]; then
    AGENTTYPE="python"
    FILETYPE="python"
	OS=linux
	BIT=64

elif [ "$COMPONENT" = "python-alpine" ]; then
    AGENTTYPE="python"
    FILETYPE="python"
	OS=alpine-linux
	BIT=64

elif [ "$COMPONENT" = "go" ]; then
    AGENTTYPE="golang-sdk"
	OS=linux

elif [ "$COMPONENT" = "csdk" ]; then
    AGENTTYPE="cpp-sdK"
    FILETYPE="cpp-sdk"
	OS=linux

elif [ "$COMPONENT" = "synthetics" ]; then
    AGENTTYPE="synthetic-server"
    FILETYPE="synthetic-server"

elif [ "$COMPONENT" = "synthetics-agent-web" -o "$COMPONENT" = "psa" ]; then
    AGENTTYPE="synthetic-eum"
    FILETYPE="synthetic-agent"

elif [ "$COMPONENT" = "synthetics-agent-api" ]; then
    AGENTTYPE="synthetic-api"
    FILETYPE="synthetic-agent"

elif [ "$COMPONENT" = "nodejs" ]; then
    AGENTTYPE="nodejs"
    OS=linux

elif [ "$COMPONENT" = "nodejs-alpine" ]; then
    AGENTTYPE="nodejs"
    OS=alpine-linux

elif [ "$COMPONENT" = "dotnet-linux" ]; then
    AGENTTYPE="dotnet"
    FILETYPE="dotnet-core"
    OS=linux_amd64

elif [ "$COMPONENT" = "smartagent" -o "$COMPONENT" = "sa" ]; then
    AGENTTYPE="appdsmartagent"
    FILETYPE="appdsmartagent"
    OS=linux
elif [ "$COMPONENT" = "cluster-agent" -o "$COMPONENT" = "ca" ]; then
    AGENTTYPE="cluster-agentt"
    FILETYPE="cluster-agent"
    OS=rhel-linux

elif [ "$COMPONENT" = "cluster-agent-alpine" -o "$COMPONENT" = "ca-alpine" ]; then
    AGENTTYPE="cluster-agentt"
    FILETYPE="cluster-agent"
    OS="alpine_linux_amd64"
else
    echo
    echo "ERROR: >$COMPONENT< is invalid"
    echo
    showValidComponents
    exit 1
fi

BASE_URL="https://download.appdynamics.com/download/downloadfile/v2/?"
EXTRA_OPTIONS=""

# Query the downloadfile api and retrieve the s3_path to the download file and version number of the artifact
echo QUERY COMMAND: curl -s -L -o "tmpout.json" "${BASE_URL}filetype=${FILETYPE}&os=${OS}&agent_type=${AGENTTYPE}&extension=${EXTENSION}&bit=${BIT}&requested_fields=s3_path,version"
curl -s -L -o "tmpout.json" "${BASE_URL}filetype=${FILETYPE}&os=${OS}&agent_type=${AGENTTYPE}&extension=${EXTENSION}&bit=${BIT}&requested_fields=s3_path,version"

# Grab only the files with the extension ($EXTENSION) specified.
fileJson=`cat "tmpout.json" | jq "first(.results[]  | select(.s3_path | test(\"${EXTENSION}\"))) | ."`
#echo fileJson=$fileJson


# Grab the file path from the json output from previous command
fileToDownload=`echo ${fileJson} | jq .s3_path | xargs`
fileVersion=`echo ${fileJson} | jq .version | xargs`

echo "File Version: ${fileVersion}"

if [ -z "$fileToDownload" ]; then
    echo "ERROR: Could not download your request: $COMPONENT"
    exit 1
fi

# If listonly specified, then do not download file.  -z is empty string.
if [ -z "$LISTONLY" ]; then

    if [[ $(isVersionGreater ${fileVersion} ${MIN_VERSION}) = "0" ]]; then

        echo
        echo "No newer version found: Existing version: ${MIN_VERSION}, Found version: ${fileVersion}"
        echo

    else

        echo
        echo "Downloading file : ${fileToDownload}"
        echo

        downloadedFile=$(basename ${fileToDownload})
        curl -L -o "${downloadedFile}" -O https://download-files.appdynamics.com/${fileToDownload}

        echo
        echo "FILENAME: $(pwd)/$downloadedFile"

        if [ "${downloadedFile##*.}" == "sh" ]; then
            chmod 755 *.sh
        fi

        if [ "${RENAME_TO}" != "" ]; then
            mv "${downloadedFile}" "${RENAME_TO}"
            echo "${RENAME_TO} file is version: ${fileVersion}" >> ${RENAME_TO}-file-version.log
        fi

    fi

fi

# cleanup
rm -f cookies.txt tmpout.json index.html
