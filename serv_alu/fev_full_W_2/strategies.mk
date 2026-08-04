.DEFAULT_GOAL := all

strategies/serv_alu.o_rd/sat/status:
	@echo "Running strategy 'sat' on 'serv_alu.o_rd'.."
	@bash -c "cd strategies/serv_alu.o_rd/sat; source run.sh"

strategies/serv_alu.o_cmp/sat/status:
	@echo "Running strategy 'sat' on 'serv_alu.o_cmp'.."
	@bash -c "cd strategies/serv_alu.o_cmp/sat; source run.sh"

strategies/serv_alu.rs1_sx/sat/status:
	@echo "Running strategy 'sat' on 'serv_alu.rs1_sx'.."
	@bash -c "cd strategies/serv_alu.rs1_sx/sat; source run.sh"

strategies/serv_alu.result_slt/sat/status:
	@echo "Running strategy 'sat' on 'serv_alu.result_slt'.."
	@bash -c "cd strategies/serv_alu.result_slt/sat; source run.sh"

strategies/serv_alu.result_lt/sat/status:
	@echo "Running strategy 'sat' on 'serv_alu.result_lt'.."
	@bash -c "cd strategies/serv_alu.result_lt/sat; source run.sh"

strategies/serv_alu.result_eq/sat/status:
	@echo "Running strategy 'sat' on 'serv_alu.result_eq'.."
	@bash -c "cd strategies/serv_alu.result_eq/sat; source run.sh"

strategies/serv_alu.result_bool/sat/status:
	@echo "Running strategy 'sat' on 'serv_alu.result_bool'.."
	@bash -c "cd strategies/serv_alu.result_bool/sat; source run.sh"

strategies/serv_alu.add_cy/sat/status:
	@echo "Running strategy 'sat' on 'serv_alu.add_cy'.."
	@bash -c "cd strategies/serv_alu.add_cy/sat; source run.sh"

strategies/serv_alu.cmp_r/sat/status:
	@echo "Running strategy 'sat' on 'serv_alu.cmp_r'.."
	@bash -c "cd strategies/serv_alu.cmp_r/sat; source run.sh"

strategies/serv_alu.add_cy_r/sat/status:
	@echo "Running strategy 'sat' on 'serv_alu.add_cy_r'.."
	@bash -c "cd strategies/serv_alu.add_cy_r/sat; source run.sh"

strategies/serv_alu.op_b_sx/sat/status:
	@echo "Running strategy 'sat' on 'serv_alu.op_b_sx'.."
	@bash -c "cd strategies/serv_alu.op_b_sx/sat; source run.sh"

strategies/serv_alu.add_b/sat/status:
	@echo "Running strategy 'sat' on 'serv_alu.add_b'.."
	@bash -c "cd strategies/serv_alu.add_b/sat; source run.sh"

.PHONY: all summary
all: strategies/serv_alu.add_b/sat/status strategies/serv_alu.add_cy/sat/status strategies/serv_alu.add_cy_r/sat/status strategies/serv_alu.cmp_r/sat/status strategies/serv_alu.o_cmp/sat/status strategies/serv_alu.o_rd/sat/status strategies/serv_alu.op_b_sx/sat/status strategies/serv_alu.result_bool/sat/status strategies/serv_alu.result_eq/sat/status strategies/serv_alu.result_lt/sat/status strategies/serv_alu.result_slt/sat/status strategies/serv_alu.rs1_sx/sat/status
	$(MAKE) -f strategies.mk summary
summary:
	@rc=0 ; \
	while read f; do \
		p=$${f#strategies/} ; p=$${p%/*/status} ; \
		if grep -q "PASS" $$f ; then \
			echo "* Successfully proved equivalence of partition $$p" ; \
		else \
			echo "* Failed to prove equivalence of partition $$p" ; rc=1 ; \
		fi ; \
	done < summary_targets.list ; \
	if [ "$$rc" -eq 0 ] ; then \
		echo "* Successfully proved designs equivalent" ; \
	fi
