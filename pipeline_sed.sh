#!/bin/bash

cat raw_chat_internal.log |\
sed -E 's/([0-9]{4})[/\-]([0-9]{2})[/\-]([0-9]{2})/\1-\2-\3/' |\
sed 'y/ABCDEFGHIJKLMNOPQRSTUVWXYZ/abcdefghijklmnopqrstuvwxyz/' |\
sed 'y/éèêáàâóòôíìîúùûÉÈÊÁÀÂÓÒÔÍÌÎÚÙÛ/eeeaaaoooiiiuuueeeaaaoooiiiuuu/' |\
sed 's/[^a-z0-9 _\[\]\-\:\!]//g' |\
sed 's/_/\-/g' |\
sed 's/error.*/& CHECK!!/g' |\
tee >(sed -n '/error/p' > error_chat_internal.log) |\
sed -n '/error/!p' > cleaned_chat_internal.log
