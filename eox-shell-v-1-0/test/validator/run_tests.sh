#!/bin/bash
# Validate the Shell documents of a test group (mandatory, recommended, informative) or the examples against the
# Shell schema, with the schemas it references: OpenEoX Core and CSAF 2.1 (referenced-schema/).

SCHEMA=eox-shell-v-1-0/schema/shell.json
REFERENCED="eox-core-v-1-0/schema/core.json eox-core-v-1-0/schema/meta.json eox-shell-v-1-0/referenced-schema/csaf.json eox-shell-v-1-0/referenced-schema/extension-content.json"
VALIDATOR=eox-shell-v-1-0/test/validator.py
if [ "$1" = "examples" ]; then
  TESTPATH=eox-shell-v-1-0/examples/*.json
else
  TESTPATH=eox-shell-v-1-0/test/validator/data/$1/*.json
fi

FAIL=0

# go to root of git repository
cd `dirname $0`/../../..

validate() {
  printf "%s" "Testing file $1 against schema ${SCHEMA} ... "
  if python3 $VALIDATOR $SCHEMA $1 ${REFERENCED}; then
    printf "%s\n" SUCCESS
  else
    printf "%s\n" FAILED
    FAIL=1
  fi
}

for i in $(ls -1 ${TESTPATH})
do
  validate $i
done

exit ${FAIL}
