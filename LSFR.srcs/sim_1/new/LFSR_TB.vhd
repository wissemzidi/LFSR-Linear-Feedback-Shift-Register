----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 23.11.2026 15:43:55
-- Design Name: 
-- Module Name: LFSR_TB - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use std.textio.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity LFSR_TB is
--  Port ( );
end LFSR_TB;

architecture Behavioral of LFSR_TB is
component LFSR 
  Port ( 
      CLK : in std_logic;
      START : in std_logic;
      S : out std_logic_vector(7 downto 0)
    );
end component;
signal CLK_TB, START_TB : std_logic := '0';
signal S_TB : std_logic_vector(7 downto 0) := "00000000";
begin


DUT : LFSR port map(CLK => CLK_TB, START => START_TB, S => S_TB);

clk: process
begin
    CLK_TB <= not CLK_TB;
    wait for 50ns;
end process;


stimulus : process
begin
    START_TB <= '0';

    wait until rising_edge(CLK_TB);
    wait for 10 ns;

    START_TB <= '1';

    wait;
end process;

end Behavioral;
