#!/bin/bash
set -e

install -d /etc/apt/keyrings
curl -SL https://www.postgresql.org/media/keys/ACCC4CF8.asc -o /etc/apt/keyrings/postgresql.asc
echo "deb [signed-by=/etc/apt/keyrings/postgresql.asc] http://apt.postgresql.org/pub/repos/apt/ $DISTRIBUTION-pgdg main" > /etc/apt/sources.list.d/pgdg.list
apt-get update
apt-get install -yqq --no-install-recommends postgresql-client
