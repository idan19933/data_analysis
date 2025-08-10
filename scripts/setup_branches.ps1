# Creates the three feature branches locally and pushes them to origin.
git checkout -b feature-mission-data
git push -u origin feature-mission-data

git checkout main
git checkout -b feature-personnel
git push -u origin feature-personnel

git checkout main
git checkout -b feature-reports
git push -u origin feature-reports
