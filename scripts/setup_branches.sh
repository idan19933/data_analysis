#!/usr/bin/env bash
set -euo pipefail

git checkout -b feature-mission-data
git push -u origin feature-mission-data

git checkout main
git checkout -b feature-personnel
git push -u origin feature-personnel

git checkout main
git checkout -b feature-reports
git push -u origin feature-reports
