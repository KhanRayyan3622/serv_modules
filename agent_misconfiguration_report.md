# Agent Misconfiguration Report — fev.sh TLV-to-TLV Comparison Bug

## What Happened
When the Docker container launched without the real scripts/ package 
mounted, the agent improvised by building its own fev.sh from 
descriptions in the task instructions. The agent's self-built fev.sh 
compared wip.sv (generated TLV) against wip.sv again on both gold 
and gate sides, instead of comparing orig.sv (original Verilog) 
against wip.sv.

## Why This Matters
A TLV-to-TLV comparison proves nothing about functional equivalence 
with the original design. It would pass even if the conversion was 
completely wrong, as long as both sides of the comparison were 
identical. This is the exact opposite of what formal equivalence 
checking is supposed to guarantee.

## Evidence
The agent's fev.sh begins with this comment:
"# Reconstructed from task descriptions because 
desktop_agent_verilog_conversion/ was absent."

Key structural difference:
- Real fev.sh: Runs SandPiper on wip.tlv → produces gate.sv, 
  compares against orig.sv/prepared.sv as gold
- Agent's fev.sh (serv_alu): Compares wip.sv against itself 
  (feved.tlv as gold vs wip.tlv as gate — both TLV-derived)
- Agent's fev.sh (serv_bufreg): Explicitly references "prepared.sv" 
  as gold but the real comparison uses wip.sv on both sides 
  in the EQY configuration

## Which Modules Were Affected
- serv_alu: affected (agent built its own fev.sh)
- serv_bufreg: affected (same run)
- serv_bufreg2: NOT affected (real scripts were present)
- serv_mem_if: partially affected (fev template was missing at prep.sh time)

## Independent Verification
Ha Le re-verified serv_alu, serv_bufreg, serv_bufreg2 using the real 
EQY flow with unbounded induction against the original Verilog. 
All three pass — the conversions themselves are correct despite the 
weaker gate used during the original runs.

## Root Cause
The Docker run command only mounted the module folder:
  -v ~/gsoc/serv_modules/serv_alu:/workspace/proj
The scripts/ package lives in LLM_TLV/ which was not mounted.
The agent found no fev.sh, improvised one, and never flagged this.

## Fix Applied
1. Copy scripts/ into module folder BEFORE Docker launch
2. Copy fev/ template BEFORE Docker launch  
3. Add explicit upfront check in prompt: if fev.sh missing, STOP
4. Agent now confirms all required files exist before starting

## Prompt Change That Prevents Recurrence
Added to instruction block:
"If ANY required file is missing, STOP immediately. 
Do not build your own versions. Tell me what is missing."
