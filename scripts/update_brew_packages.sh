#!/bin/bash

if [ $(which brew) ]; then
    STAMPFILE="/tmp/.brewupdatedate"

    # Time to update brew?
    if [[ -f "${STAMPFILE}" ]]; then
        oldDate=$(cat "${STAMPFILE}")
    else
        oldDate=0
    fi
    currDate=$(date +%s)

    # Ensure oldDate is a valid number
    if ! [[ "${oldDate}" =~ ^[0-9]+$ ]]; then
        oldDate=0
    fi

    if [[ ${currDate} -gt $((${oldDate}+86399)) ]]; then
        screen -ls | grep brewupdategrade
        if [ $? != 0 ]; then
            echo "starting brew update upgrade in screen brewupdategrade"
            sleep 1
            screen -dmS brewupdategrade bash -c '{ echo ""; echo ""; date; brew update; brew upgrade; } >> /tmp/iterm_brew_updates 2>&1'
            echo ${currDate} > ${STAMPFILE}
        else
            echo "A screen brewupdategrade is already in progress.. skip."
        fi
    fi
else
    exit
fi

