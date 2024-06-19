LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;
USE ieee.std_logic_textio.ALL;

LIBRARY std;
USE std.textio.ALL;

ENTITY goertzel_tb IS
END ENTITY goertzel_tb;

ARCHITECTURE Behavioral OF goertzel_tb IS

    COMPONENT goertzel IS
        GENERIC (
            N : POSITIVE := 135;
            SIG_BW : POSITIVE := 12;
            INT_BW : POSITIVE := 20
        );
        PORT (
            Clk_CI : IN STD_LOGIC;
            Rst_RBI : IN STD_LOGIC;
            Sample_SI : IN UNSIGNED(SIG_BW - 1 DOWNTO 0);
            Magnitude_sq_SO : OUT SIGNED(INT_BW - 1 DOWNTO 0);
            En_SI : IN STD_LOGIC;
            Done_SO : OUT STD_LOGIC
        );
    END COMPONENT;

    SIGNAL Clk_CI : STD_LOGIC := '0';
    SIGNAL Rst_RBI : STD_LOGIC := '1';
    SIGNAL Sample_SI : UNSIGNED(11 DOWNTO 0) := (others => '0');
    SIGNAL Magnitude_sq_SO : SIGNED(19 DOWNTO 0);
    SIGNAL En_SI : STD_LOGIC := '0';
    SIGNAL Done_SO : STD_LOGIC;

    CONSTANT Clk_Period : TIME := 10 ns;

BEGIN
    UUT: goertzel
        PORT MAP (
            Clk_CI => Clk_CI,
            Rst_RBI => Rst_RBI,
            Sample_SI => Sample_SI,
            Magnitude_sq_SO => Magnitude_sq_SO,
            En_SI => En_SI,
            Done_SO => Done_SO
        );

    -- Clock generation process
    Clock_Process: PROCESS
    BEGIN
        WHILE TRUE LOOP
            Clk_CI <= '1';
            WAIT FOR Clk_Period / 2;
            Clk_CI <= '0';
            WAIT FOR Clk_Period / 2;
        END LOOP;
    END PROCESS;

    Stimulus_Process: PROCESS
        VARIABLE file_line : LINE;
        VARIABLE var_data : INTEGER;
        FILE infile : TEXT;
        VARIABLE Sample_SI_var : UNSIGNED(11 DOWNTO 0);
    BEGIN
        -- eNr the initial setup
        WAIT FOR 100 ns;
        Rst_RBI <= '0';
--        WAIT FOR 100 ns; -- Give some time for the reset to settle
        -- Enable the filter
        En_SI <= '1';
        -- Read waveforms
        -- Sine waveforms
        FILE_OPEN(infile, "D:/Microelectronics_HWSW Co-Design/S24_Homework_project/waveforms/sine_wave_150000Hz_0deg.txt", READ_MODE);
        WHILE NOT ENDFILE(infile) LOOP
            READLINE(infile, file_line);
            READ(file_line, var_data);
            Sample_SI_var := TO_UNSIGNED(var_data, Sample_SI_var'LENGTH);
            Sample_SI <= Sample_SI_var;
            WAIT FOR Clk_Period;
        END LOOP;
        FILE_CLOSE(infile);
        FILE_OPEN(infile, "D:/Microelectronics_HWSW Co-Design/S24_Homework_project/waveforms/sine_wave_150000Hz_30deg.txt", READ_MODE);
        WHILE NOT ENDFILE(infile) LOOP
            READLINE(infile, file_line);
            READ(file_line, var_data);
            Sample_SI_var := TO_UNSIGNED(var_data, Sample_SI_var'LENGTH);
            Sample_SI <= Sample_SI_var;
            WAIT FOR Clk_Period;
        END LOOP;
        FILE_CLOSE(infile);
        FILE_OPEN(infile, "D:/Microelectronics_HWSW Co-Design/S24_Homework_project/waveforms/sine_wave_150000Hz_45deg.txt", READ_MODE);
        WHILE NOT ENDFILE(infile) LOOP
            READLINE(infile, file_line);
            READ(file_line, var_data);
            Sample_SI_var := TO_UNSIGNED(var_data, Sample_SI_var'LENGTH);
            Sample_SI <= Sample_SI_var;
            WAIT FOR Clk_Period;
        END LOOP;
        FILE_CLOSE(infile);
        FILE_OPEN(infile, "D:/Microelectronics_HWSW Co-Design/S24_Homework_project/waveforms/sine_wave_150000Hz_90deg.txt", READ_MODE);
        WHILE NOT ENDFILE(infile) LOOP
            READLINE(infile, file_line);
            READ(file_line, var_data);
            Sample_SI_var := TO_UNSIGNED(var_data, Sample_SI_var'LENGTH);
            Sample_SI <= Sample_SI_var;
            WAIT FOR Clk_Period;
        END LOOP;
        FILE_CLOSE(infile);
        FILE_OPEN(infile, "D:/Microelectronics_HWSW Co-Design/S24_Homework_project/waveforms/sine_wave_150000Hz_120deg.txt", READ_MODE);
        WHILE NOT ENDFILE(infile) LOOP
            READLINE(infile, file_line);
            READ(file_line, var_data);
            Sample_SI_var := TO_UNSIGNED(var_data, Sample_SI_var'LENGTH);
            Sample_SI <= Sample_SI_var;
            WAIT FOR Clk_Period;
        END LOOP;
        FILE_CLOSE(infile);
        -- Square waveforms
        FILE_OPEN(infile, "D:/Microelectronics_HWSW Co-Design/S24_Homework_project/waveforms/square_wave_150000Hz_0deg.txt", READ_MODE);
        WHILE NOT ENDFILE(infile) LOOP
            READLINE(infile, file_line);
            READ(file_line, var_data);
            Sample_SI_var := TO_UNSIGNED(var_data, Sample_SI_var'LENGTH);
            Sample_SI <= Sample_SI_var;
            WAIT FOR Clk_Period;
        END LOOP;
        FILE_CLOSE(infile);
        FILE_OPEN(infile, "D:/Microelectronics_HWSW Co-Design/S24_Homework_project/waveforms/square_wave_150000Hz_30deg.txt", READ_MODE);
        WHILE NOT ENDFILE(infile) LOOP
            READLINE(infile, file_line);
            READ(file_line, var_data);
            Sample_SI_var := TO_UNSIGNED(var_data, Sample_SI_var'LENGTH);
            Sample_SI <= Sample_SI_var;
            WAIT FOR Clk_Period;
        END LOOP;
        FILE_CLOSE(infile);
        FILE_OPEN(infile, "D:/Microelectronics_HWSW Co-Design/S24_Homework_project/waveforms/square_wave_150000Hz_45deg.txt", READ_MODE);
        WHILE NOT ENDFILE(infile) LOOP
            READLINE(infile, file_line);
            READ(file_line, var_data);
            Sample_SI_var := TO_UNSIGNED(var_data, Sample_SI_var'LENGTH);
            Sample_SI <= Sample_SI_var;
            WAIT FOR Clk_Period;
        END LOOP;
        FILE_CLOSE(infile);
        FILE_OPEN(infile, "D:/Microelectronics_HWSW Co-Design/S24_Homework_project/waveforms/square_wave_150000Hz_90deg.txt", READ_MODE);
        WHILE NOT ENDFILE(infile) LOOP
            READLINE(infile, file_line);
            READ(file_line, var_data);
            Sample_SI_var := TO_UNSIGNED(var_data, Sample_SI_var'LENGTH);
            Sample_SI <= Sample_SI_var;
            WAIT FOR Clk_Period;
        END LOOP;
        FILE_CLOSE(infile);
        FILE_OPEN(infile, "D:/Microelectronics_HWSW Co-Design/S24_Homework_project/waveforms/square_wave_150000Hz_120deg.txt", READ_MODE);
        WHILE NOT ENDFILE(infile) LOOP
            READLINE(infile, file_line);
            READ(file_line, var_data);
            Sample_SI_var := TO_UNSIGNED(var_data, Sample_SI_var'LENGTH);
            Sample_SI <= Sample_SI_var;
            WAIT FOR Clk_Period;
        END LOOP;
        FILE_CLOSE(infile);    
        -- Triangle waveforms
        FILE_OPEN(infile, "D:/Microelectronics_HWSW Co-Design/S24_Homework_project/waveforms/triangle_wave_150000Hz_0deg.txt", READ_MODE);
        WHILE NOT ENDFILE(infile) LOOP
            READLINE(infile, file_line);
            READ(file_line, var_data);
            Sample_SI_var := TO_UNSIGNED(var_data, Sample_SI_var'LENGTH);
            Sample_SI <= Sample_SI_var;
            WAIT FOR Clk_Period;
        END LOOP;
        FILE_CLOSE(infile);   
        FILE_OPEN(infile, "D:/Microelectronics_HWSW Co-Design/S24_Homework_project/waveforms/triangle_wave_150000Hz_30deg.txt", READ_MODE);
        WHILE NOT ENDFILE(infile) LOOP
            READLINE(infile, file_line);
            READ(file_line, var_data);
            Sample_SI_var := TO_UNSIGNED(var_data, Sample_SI_var'LENGTH);
            Sample_SI <= Sample_SI_var;
            WAIT FOR Clk_Period;
        END LOOP;
        FILE_CLOSE(infile);       
        FILE_OPEN(infile, "D:/Microelectronics_HWSW Co-Design/S24_Homework_project/waveforms/triangle_wave_150000Hz_45deg.txt", READ_MODE);
        WHILE NOT ENDFILE(infile) LOOP
            READLINE(infile, file_line);
            READ(file_line, var_data);
            Sample_SI_var := TO_UNSIGNED(var_data, Sample_SI_var'LENGTH);
            Sample_SI <= Sample_SI_var;
            WAIT FOR Clk_Period;
        END LOOP;
        FILE_CLOSE(infile);
        FILE_OPEN(infile, "D:/Microelectronics_HWSW Co-Design/S24_Homework_project/waveforms/triangle_wave_150000Hz_90deg.txt", READ_MODE);
        WHILE NOT ENDFILE(infile) LOOP
            READLINE(infile, file_line);
            READ(file_line, var_data);
            Sample_SI_var := TO_UNSIGNED(var_data, Sample_SI_var'LENGTH);
            Sample_SI <= Sample_SI_var;
            WAIT FOR Clk_Period;
        END LOOP;
        FILE_CLOSE(infile);       
        FILE_OPEN(infile, "D:/Microelectronics_HWSW Co-Design/S24_Homework_project/waveforms/triangle_wave_150000Hz_120deg.txt", READ_MODE);
        WHILE NOT ENDFILE(infile) LOOP
            READLINE(infile, file_line);
            READ(file_line, var_data);
            Sample_SI_var := TO_UNSIGNED(var_data, Sample_SI_var'LENGTH);
            Sample_SI <= Sample_SI_var;
            WAIT FOR Clk_Period;
        END LOOP;
        FILE_CLOSE(infile);        
        -- Disable the filter
        En_SI <= '0';

        -- Wait and observe for a longer period
        WAIT ;

    END PROCESS;

END ARCHITECTURE Behavioral;
