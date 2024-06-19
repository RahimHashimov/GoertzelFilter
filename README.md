
# Goertzel Filter Project - README

## Project Overview

This project involves the design and verification of a Goertzel Filter. The filter is designed to detect specific signal frequencies and is implemented using synthesizable VHDL code. The project includes literature research, design, and verification stages.

## Team Members

- Rahim Hashimov 7216405
- Ilker Kurtulan 7218727
- Igor Risteski  7219281
- Nhat Lam Nguyen 7219037


## Objectives

1. **Goertzel Algorithm Description**

     - **Intermediate Sum Calculation in Goertzel Algorithm**:
        <br>This process is part of the Goertzel algorithm that calculates the intermediate sum `Sum`. It converts the 12-bit unsigned input `Sample_SI` to a 20-bit signed value for internal processing. The sum is computed by combining the converted input, a scaled previous state `s1_D`, and an adjusted previous state `s2_D`. The result is then truncated to fit the 20-bit internal width and assigned to the state variable `s0`. The state variables s1_D and `s2_D` are updated for the next iteration, where `s1_D` takes the value of `s0` and `s2_D` takes the value of `s1_D`.
        ```vhdl
        Sum <= resize(SIGNED('0' & Sample_SI), INT_BW + LSB_TRUNC) +
        resize(SHIFT_RIGHT(C * s1_D, C_F - LSB_TRUNC), INT_BW + LSB_TRUNC) -
        SHIFT_LEFT(resize(s2_D, INT_BW + LSB_TRUNC), LSB_TRUNC);
        s0 <= Sum(INT_BW + LSB_TRUNC - 1 DOWNTO LSB_TRUNC); 
        s1_D <= s0;
        s2_D <= s1_D;

     - **Input Sample Conversion**: Converts the 12-bit unsigned input sample `Sample_SI` to a 20-bit signed value.
     - **Scaled Previous State**: Multiplies the previous state `s1_D` by the constant `C` and scales it down.
     - **Previous State Adjustment**: Adjusts the second previous state `s2_D` by scaling it before subtraction.
     - **Summation**: Sums the converted input sample, scaled previous state, and adjusted second previous state.
     - **State Variable Update**: Truncates the result to fit the bit width of `s0`.

   - **Explanation of Truncation and Shifting**:
     - **Truncation**: Ensures signals fit within defined bit widths to prevent overflow.
     - **Right Shifting**: Scales down products to match bit widths.
     - **Left Shifting**: Scales values appropriately in the recurrence relation.



2. **Literature Research**
   - Perform research on the state of the art (SoA) for Goertzel ASIC and FPGA implementations using sources like IEEExplore.

3. **Design Specifications**
     - **Clk_CI**: Clock input signal that synchronizes the processing.
     - **Rst_RBI**: Active-low reset signal to initialize the filter.
     - **Sample_SI**: 12-bit unsigned input signal representing the sampled data.
     - **Magnitude_sq_SO**: Output signal providing the squared magnitude of the detected frequency.
     - **En_SI**: Enable signal to start the filter processing.
     - **Done_SO**: Output signal indicating the completion of processing.

     ![Sketch of Goertzel Filter](./goertzel_filter.PNG)


4. **Verification**
   - Verify the design using a VHDL testbench with stimuli data generated in Octave or Matlab.
   - Test Cases:
     - **Sine Waves**: 150 kHz, 149 kHz, 151 kHz, 5 kHz, 200 kHz
     - **Square Waves**: 150 kHz, 16 kHz, 10 kHz, 200 kHz
     - **Triangle Waves**: 150 kHz, 149 kHz, 151 kHz, 5 kHz, 200 kHz
     - **Phase Angles**: 0°, 30°, 45°, 90°, 120°

## Files and Directories

- **VHDL Code**: Contains the synthesizable VHDL files for the Goertzel Filter.
- **Testbench**: VHDL testbench files and generated stimuli data.
- **Documentation**: Research papers and documentation on the Goertzel Algorithm and its implementations.

## Usage

1. **Setting Up**
   - Ensure all VHDL files are compiled using a suitable VHDL compiler.
   - Place the testbench and stimuli data files in the appropriate directories.

2. **Running the Testbench**
   - Execute the VHDL testbench to verify the filter's performance against the provided test cases.

3. **Analysis**
   - Analyze the output to ensure the filter detects the specified frequencies correctly.

## Contributions

- Each team member should document their contributions in the project log.

## Contact

For any questions or further information, please contact Prof. Dr. Peter Schulz.
