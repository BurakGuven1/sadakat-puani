#!/bin/bash
export NLS_LANG=.AL32UTF8

sqlplus -s / as sysdba <<EOF
WHENEVER SQLERROR EXIT SQL.SQLCODE
ALTER SESSION SET CONTAINER=FREEPDB1;
GRANT SELECT_CATALOG_ROLE TO ${APP_USER};
EOF

for f in /opt/loyalty/sql/*.sql; do
  [ -e "$f" ] || continue
  echo "Calistiriliyor: $f"
  sqlplus -s -L "${APP_USER}/${APP_USER_PASSWORD}@localhost/FREEPDB1" @"$f" </dev/null
done
