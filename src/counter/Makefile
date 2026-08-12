# run
out/counter.vcd: out/counter
	@cd out; vvp counter

.PHONY: show

show: out/counter.vcd
	@surfer $<

out:
	@mkdir -p $@

# build
out/counter: out counter.v tb_counter.v
	@iverilog -o $@ counter.v tb_counter.v
