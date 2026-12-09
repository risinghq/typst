WASM_TARGET = wasm32-unknown-unknown

.PHONY: all wasm tex check package
all: wasm tex

wasm:
	cargo gc build --locked --release -p pgfbox --target $(WASM_TARGET)
	wasm-opt -Oz --enable-bulk-memory --enable-nontrapping-float-to-int --enable-sign-ext --enable-mutable-globals \
		-o pgfbox.wasm target/$(WASM_TARGET)/release/pgfbox.wasm

tex:
	python3 tex/build.py

check:
	cargo gc test --locked --workspace
	typst compile --root . tests/stream.typ target/stream.pdf
	typst compile --root . tests/figures.typ target/figures.pdf
	python3 tests/diagnostics.py

package: all
	tar -czf target/package.tar.gz --transform 's,^,pgfbox/,' \
		typst.toml lib.typ README.md LICENSE \
		pgfbox.wasm latex.wasm rust-tikz.LICENSE \
		$$(git ls-files examples)
