VERSION      = 1.0.5
GROUPID      = project/_42algoritmos
ARTIFACTID   = console-app-archetype

HAML_VERSION = 4.0.7
HAML_OPT     = -f xhtml --double-quote-attributes
HAML         = haml _$(HAML_VERSION)_ $(HAML_OPT)

XML=\
	pom.xml \
	src/main/resources/META-INF/maven/archetype-metadata.xml\
    src/main/resources/archetype-resources/pom.xml\
    src/main/resources/archetype-resources/src/main/resources/log4j2.xml

all: $(XML)

pom.xml: installer.haml
	$(HAML) $^ | xmllint --format - > $@

src/main/resources/META-INF/maven/archetype-metadata.xml: config.haml
	mkdir -p src/main/resources/META-INF/maven
	$(HAML) $^ | xmllint --format - > $@

src/main/resources/archetype-resources/pom.xml: app.haml
	$(HAML) $^ | xmllint --format - > $@

src/main/resources/archetype-resources/src/main/resources/log4j2.xml: log4j2.haml
	mkdir -p src/main/resources/archetype-resources/src/main/resources
	$(HAML) $^ | xmllint --format - > $@

install:$(XML)
	mvn install

uninstall:
	rm -rf ${HOME}/.m2/repository/$(GROUPID)/$(ARTIFACTID)/$(VERSION)

clean:
	rm pom.xml
	rm src/main/resources/META-INF/maven/archetype-metadata.xml
	rm src/main/resources/archetype-resources/pom.xml
	rm src/main/resources/archetype-resources/src/main/resources/log4j2.xml
