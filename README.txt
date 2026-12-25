# SWYNEX VLSI DESIGN INTERNSHIP
## Task 1 – Specify Logic

### 1. Project Title
Digital Controller (Simulated)

### 2. Objective
The objective of this task is to specify the logic of a digital controller using the supplied practice dataset. The controller produces an output based on reset, enable, input_a and input_b.

### 3. Input and Output Details

Inputs:
- reset
- enable
- input_a
- input_b

Output:
- expected_output

### 4. Logic Description
The controller output becomes 1 only when:
- reset = 0
- enable = 1
- input_a = 1
- input_b = 1

For all other input combinations, the output is 0.

### 5. Boolean Expression

Y = NOT(reset) AND enable AND input_a AND input_b

### 6. Clock and Reset Assumptions
- Clock: Positive-edge triggered (design assumption).
- Reset: Active-high.
- When reset = 1, output becomes 0.
- Enable must be 1 for normal operation.
- Both input_a and input_b must be 1 to produce output 1.

### 7. Validation

Three test cases were prepared:

- T01: Normal input.
- T02: Missing or empty input.
- T03: Constraint violation.

The expected and observed outputs were compared using the selected logic.

Additional Validation Rules:

1. Missing Input:
If any required input is missing, the output is treated as 0.

2. Invalid Input:
If any binary input has a value other than 0 or 1, the output is treated as 0.

These are design assumptions used for validation. They are not explicitly specified in the original task brief.
### 8. Limitations

- The project uses supplied synthetic practice data.
- Clock behavior is a documented design assumption.
- The validation results recorded in Excel are preliminary logic checks; independent Verilog simulation will be performed in the later tasks.

### 9. Conclusion
The digital controller logic was specified using a truth table and Boolean expression. Clock and reset assumptions were documented, and three preliminary validation cases were prepared.
