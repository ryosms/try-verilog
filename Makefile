.PHONY: reformat check clean

reformat:
	verible-verilog-format --inplace src/*.v

check:
	verible-verilog-lint src/*.v

clean:
	rm -rf out/*

# -- dev

.PHONY: initialize \
	install-icarus-verilog \
	install-surfer \
	install-verible

initialize: install-icarus-verilog install-surfer install-verible
	@mkdir -p src/out

install-icarus-verible:
	brew install icarus-verilog

install-surfer:
	brew install surfer

install-verible:
	brew trust chipsalliance/verible
	brew tap chipsalliance/verible
	brew install verible
