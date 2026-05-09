.PHONY: all test clean comp run waveverdi

FILELIST := build.cud
SDF_FILE := switch_4port_synth_top_cg_on.sdf
TOP_SDF = switch_test.dut

all: clean comp run waveverdi
test: comp run

clean:
	\rm -rf simv* csrc* *.log *.fsdb *.rc *.key \
	        verdi_config_file verdiLog *.conf simv.vdb ucli.key

comp:
	vcs -full64 -f $(FILELIST) -sverilog -kdb +vcs+fsdbon \
	    +define+GLS +define+FSDB \
	    +vcs+initmem=0 \
	    +sdfverbose \
	    +neg_tchk \
	    -negdelay \
	    -sdf max:$(TOP_SDF):$(SDF_FILE) \
	    -l comp_sdf.log

run:
	qrsh -V -cwd -b y -q normal ./simv -l gls_run_sdf.log

waveverdi:
	verdi -ssf novas.fsdb
	
coverage:
	verdi -cov -covdir coverage.vdb
