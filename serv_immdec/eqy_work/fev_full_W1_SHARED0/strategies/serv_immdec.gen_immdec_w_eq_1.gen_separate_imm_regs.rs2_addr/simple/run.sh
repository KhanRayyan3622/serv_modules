yosys -ql run.log run.ys
if grep "SAT temporal induction proof finished - model found for base case: FAIL!" run.log > /dev/null ; then
	echo FAIL > status
	echo "Could not prove equivalence of partition 'serv_immdec.gen_immdec_w_eq_1.gen_separate_imm_regs.rs2_addr' using strategy 'simple'"
elif grep "Reached maximum number of time steps -> proof failed." run.log > /dev/null ; then
	echo UNKNOWN > status
	echo "Could not prove equivalence of partition 'serv_immdec.gen_immdec_w_eq_1.gen_separate_imm_regs.rs2_addr' using strategy 'simple'"
elif grep "Induction step proven: SUCCESS!" run.log > /dev/null ; then
	echo PASS > status
	echo "Proved equivalence of partition 'serv_immdec.gen_immdec_w_eq_1.gen_separate_imm_regs.rs2_addr' using strategy 'simple'"
else
	echo ERROR > status
	echo "Execution of strategy 'simple' on partition 'serv_immdec.gen_immdec_w_eq_1.gen_separate_imm_regs.rs2_addr' encountered an error.
Details can be found in 'eqy_work/fev_full_W1_SHARED0/strategies/serv_immdec.gen_immdec_w_eq_1.gen_separate_imm_regs.rs2_addr/simple/run.log'."
	exit 1
fi
exit 0

