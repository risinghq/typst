VERSION = $(shell sed -n 's/^version = "\(.*\)"$$/\1/p' typst.toml)
INSTALL = target/packages/local/mechanics/$(VERSION)

.PHONY: package check
package:
	mkdir -p target
	tar -czf target/package.tar.gz --transform 's,^,mechanics/,' \
		typst.toml lib.typ README.md example.typ -C ../.. LICENSE

# Compiles the example against the archive, installed as a reader installs it.
check: package
	rm -rf target/packages
	mkdir -p $(INSTALL)
	tar -xzf target/package.tar.gz -C $(INSTALL) --strip-components=1
	typst compile --package-path target/packages $(INSTALL)/example.typ target/example.pdf
