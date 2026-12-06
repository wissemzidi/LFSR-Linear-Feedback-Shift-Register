----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 23.11.2026 13:53:57
-- Design Name: 
-- Module Name: DFF_RS_TB - Behavioral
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

entity DFF_RS_TB is
--  Port ( );
end DFF_RS_TB;

architecture Behavioral of DFF_RS_TB is
component DFF_RS 
    Port ( 
       D : in STD_LOGIC;
       Set : in STD_LOGIC;
       Reset : in STD_LOGIC;
       CLK : in STD_LOGIC;
       Q : out STD_LOGIC;
       Qn : out STD_LOGIC
       );
end component;
signal D_TB, Set_TB, Reset_TB, CLK_TB, Q_TB, Qn_TB : std_logic := '0';
begin

DUT : DFF_RS port map(D => D_TB, Set => Set_TB, Reset => Reset_TB, CLK => CLK_TB, Q => Q_TB, Qn => Qn_TB);


clk: process
begin
    CLK_TB <= not CLK_TB;
    wait for 50ns;
end process;

sett: process
begin
    Set_TB <= '1'; wait for 250ns;
    Set_TB <= '0'; wait for 270ns;
    Set_TB <= '1'; wait for 480ns;
end process;


resett: process
begin
    Reset_TB <= '1'; wait for 40ns;
    Reset_TB <= '0'; wait for 180ns;
    Reset_TB <= '1'; wait for 780ns;
end process;


input : process
begin
    D_TB <= '0'; wait for 60ns;
    D_TB <= '1'; wait for 370ns;
    D_TB <= '0'; wait for 230ns;
    D_TB <= '1'; wait for 340ns;
end process;


end Behavioral;
