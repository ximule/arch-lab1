.PHONY: build-docs lint clean

PLANTUML_JAR := /tmp/plantuml.jar
OUT_DIR := evidence

lint:
	./lint.sh

build-docs:
	mkdir -p $(OUT_DIR)
	@if [ ! -f "$(PLANTUML_JAR)" ]; then \
		curl -sL https://github.com/plantuml/plantuml/releases/latest/download/plantuml.jar -o "$(PLANTUML_JAR)"; \
	fi
	java -jar "$(PLANTUML_JAR)" -tpng docs/architecture/c4-context.puml -o /workspaces/arch-lab1/$(OUT_DIR)
	java -jar "$(PLANTUML_JAR)" -tpng docs/architecture/context-map.puml -o /workspaces/arch-lab1/$(OUT_DIR)
	java -jar "$(PLANTUML_JAR)" -tpng docs/architecture/c4-container.puml -o /workspaces/arch-lab1/$(OUT_DIR)

clean:
	rm -f $(OUT_DIR)/*.png