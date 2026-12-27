#!/bin/bash
docker compose exec -T -e NLS_LANG=.AL32UTF8 db \
  sqlplus -s loyalty/Loyalty1234@localhost/FREEPDB1 < "$1"
