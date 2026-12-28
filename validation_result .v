Simulation and Functional Verification

The simulation waveform was examined to verify the output behaviour against the expected results derived from the truth table.

1 Validation Test Cases
Three test cases were recorded in the supplied validation sheet.

Test Case	Input Condition	Expected Output	Observed Output	Result
T08	R=0, E=1, A=1, B=1	1	1	PASS
T01	R=0, E=0, A=0, B=0	0	0	PASS
T16	R=1, E=1, A=1, B=1	0	0	PASS


2 Validation Results
T08 – Normal Valid Input

All required input conditions are satisfied. The output becomes HIGH.

T01 – Enable Disabled

The Enable input is LOW. Therefore, the output remains LOW.

T16 – Reset Active

The Reset input is HIGH. Therefore, the output remains LOW.

All three selected test cases produced the expected outputs.
