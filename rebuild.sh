#!/usr/bin/env bash

sphinx-build -b rst ../digitalearthau/docs/cli_and_api/ .
sed -i 's/\.rst//g' Home.rst

git commit -am "Updating documentation"
git push origin

