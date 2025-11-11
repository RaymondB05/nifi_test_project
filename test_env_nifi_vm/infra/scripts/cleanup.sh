#!/bin/bash
# Supprime tous les containers NiFi et Registry sur la VM

echo "Stopping and removing containers..."
docker stop nifi-test nifi-registry-test 2>/dev/null
docker rm nifi-test nifi-registry-test 2>/dev/null
echo "Cleanup done."
