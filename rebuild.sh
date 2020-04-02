#!/usr/bin/env bash

sphinx-build -b rst ../digitalearthau/docs/cli_and_api/ .

git commit -am "Updating documentation"
git push origin

