#!/usr/bin/env bash
set -e

mkdir -p output/temp

echo "Generating CVs"

# Intermediate
pandoc content/contact.md -t html -o output/temp/contact.html
pandoc content/skills.md  -t html -o output/temp/skills.html
pandoc content/languages.md -t html -o output/temp/languages.html

echo "Generated Intermediates"

# Pretty HTML
pandoc content/header.md \
  content/about.md \
  content/projects.md \
  content/experience.md \
  content/education.md \
  --template=templates/pretty.html \
  --css=templates/style.css \
  --resource-path=templates:assets \
  --embed-resources \
  -V contact="$(cat output/temp/contact.html)" \
  -V skills="$(cat output/temp/skills.html)" \
  -V languages="$(cat output/temp/languages.html)" \
  -o output/cv_pretty.html

# ATS HTML
pandoc content/header.md \
  content/about.md \
  content/contact.md \
  content/skills.md \
  content/projects.md \
  content/experience.md \
  content/education.md \
  --template=templates/ats.html \
  -o output/cv_ats.html

echo "CVs generated in /output"

# Remove temp files.
rm -r output/temp
