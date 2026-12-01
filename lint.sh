#!/usr/bin/env bash
set -euo pipefail

PLANTUML_JAR="/tmp/plantuml.jar"
if [ ! -f "$PLANTUML_JAR" ]; then
  echo "Downloading plantuml.jar..."
  curl -sL https://github.com/plantuml/plantuml/releases/latest/download/plantuml.jar -o "$PLANTUML_JAR"
fi

echo "Checking PlantUML syntax..."
java -jar "$PLANTUML_JAR" -checkonly docs/architecture/*.puml

echo "Checking Context Mapper DSL file..."
test -s docs/architecture/context-map.cml

echo "Lint passed successfully."