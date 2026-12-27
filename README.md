SWYNEX TECHNOLOGIES – VLSI DESIGN INTERNSHIP

Task 01: Specify Logic

1. Objective

To design and simulate a digital controller using Verilog HDL and validate its logical behaviour.

2. Tools Used

- Xilinx Vivado
- Verilog HDL
- Vivado XSim Simulator
- Windows operating system

3. Design Description

The controller accepts four inputs:

- Clock
- Reset
- Enable
- Input A
- Input B

It produces one output, Output Y.

The implemented logic is:

Y = ~reset & enable & input_a & input_b

The output is registered on the rising edge of the clock. Reset is synchronous and active-high.

4. Functional Testing

All 16 combinations from the supplied practice dataset were simulated.

Result: 16 functional test cases passed.

5. Additional Validation

- Normal input validation: Passed.
- Missing/unknown input validation: Passed.
- Constraint-violation range check: Passed at testbench level.

Note: The controller uses 1-bit input ports. The invalid value 2 was checked separately using an integer in the testbench; it was not rejected by the controller itself.

6. Evidence

The simulation output and waveform screenshots are included in the Simulation Evidence folder.

7. Limitations

The practice dataset is synthetic. The design uses a synchronous active-high reset assumption because the original dataset does not specify reset timing.

8. Conclusion

The Verilog controller was simulated successfully in Vivado. All 16 functional test cases and the additional validation checks passed.