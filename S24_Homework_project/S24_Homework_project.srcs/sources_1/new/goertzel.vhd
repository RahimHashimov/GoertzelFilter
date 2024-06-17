-- goertzel.vhd
LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY goertzel IS
    GENERIC (
        N : POSITIVE := 135;
        SIG_BW : POSITIVE := 12;
        INT_BW : POSITIVE := 20;
        LSB_TRUNC : POSITIVE := 5;
        MAG_TRUNC : POSITIVE := 11;
        C_F : POSITIVE := 17 -- # of bits of fractional part of C
    );
    PORT (
        Clk_CI : IN STD_LOGIC;
        Rst_RBI : IN STD_LOGIC;
        Sample_SI : IN UNSIGNED(SIG_BW - 1 DOWNTO 0);
        Magnitude_sq_SO : OUT SIGNED(INT_BW - 1 DOWNTO 0);
        En_SI : IN STD_LOGIC;
        Done_SO : OUT STD_LOGIC
    );
END ENTITY goertzel;

ARCHITECTURE Behavioral OF goertzel IS
    SIGNAL s0, s1_D, s2_D : SIGNED(INT_BW - 1 DOWNTO 0);
    SIGNAL Sum : SIGNED(INT_BW + LSB_TRUNC DOWNTO 0);
    SIGNAL Active_V : STD_LOGIC;
    CONSTANT C : SIGNED(INT_BW - 1 DOWNTO 0) := TO_SIGNED(126561, INT_BW); -- 0x1EF61 in decimal

BEGIN
    PROCESS (Clk_CI)
    BEGIN
        IF rising_edge(Clk_CI) THEN
            IF Rst_RBI = '1' THEN
                s1_D <= (OTHERS => '0');
                s2_D <= (OTHERS => '0');
                Done_SO <= '0';
                Active_V <= '0';
            ELSE
                IF En_SI = '1' THEN
                    Active_V <= '1';
                END IF;
                IF Active_V = '1' THEN
                    Sum <= RESIZE(SIGNED('0' & Sample_SI), Sum'LENGTH) +
                           RESIZE(SHIFT_RIGHT(C * s1_D, C_F - LSB_TRUNC), Sum'LENGTH) -
                           SHIFT_LEFT(RESIZE(s2_D, Sum'LENGTH), LSB_TRUNC);
                    s0 <= Sum(INT_BW + LSB_TRUNC - 1 DOWNTO LSB_TRUNC);
                    s2_D <= s1_D;
                    s1_D <= s0;
                ELSE
                    s1_D <= (OTHERS => '0');
                    s2_D <= (OTHERS => '0');
                END IF;
                IF En_SI = '0' THEN
                    Done_SO <= '1';
                END IF;
            END IF;
        END IF;
    END PROCESS;

    PROCESS (Clk_CI)
    BEGIN
        IF rising_edge(Clk_CI) THEN
            IF Rst_RBI = '1' THEN
                Magnitude_sq_SO <= (OTHERS => '0');
            ELSE
                Magnitude_sq_SO <= RESIZE(SHIFT_RIGHT(
                                 s1_D * s1_D + s2_D * s2_D - SHIFT_RIGHT(s1_D * s2_D * C, C_F),
                                 MAG_TRUNC), Magnitude_sq_SO'LENGTH);
            END IF;
        END IF;
    END PROCESS;
END ARCHITECTURE Behavioral;
