# Factorial Calculator using Verilog

## Description

A simple Verilog RTL project that calculates the factorial of a 4-bit input number. The design uses sequential logic and provides a `done` signal when the calculation is complete.

## Files

* `factorial.v` – Main factorial RTL design
* `factorial_tb.v` – Verilog testbench
* `expected_output.txt` – Expected simulation results

## Inputs

| Signal  | Width | Description                  |
| ------- | ----: | ---------------------------- |
| `clk`   |     1 | Clock signal                 |
| `reset` |     1 | Active-high reset            |
| `start` |     1 | Starts factorial calculation |
| `n`     |     4 | Input number                 |

## Outputs

| Signal   | Width | Description                       |
| -------- | ----: | --------------------------------- |
| `result` |    32 | Factorial result                  |
| `done`   |     1 | Indicates calculation is complete |

## Example

For an input of `5`:

`5! = 5 × 4 × 3 × 2 × 1 = 120`

For an input of `4`:

`4! = 4 × 3 × 2 × 1 = 24`

## Expected Output

```text
Input = 5, Factorial = 120
Input = 4, Factorial = 24
```

## Simulation

The project can be simulated using tools such as **Icarus Verilog**, **ModelSim**, or **Vivado**.

## Author

Factorial Calculator – Verilog HDL Project
