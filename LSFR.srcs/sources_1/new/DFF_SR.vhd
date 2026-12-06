----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 23.11.2026 13:44:10
-- Design Name: 
-- Module Name: DFF_RS - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity DFF_RS is
    Port ( D : in STD_LOGIC;
           Set : in STD_LOGIC;
           Reset : in STD_LOGIC;
           CLK : in STD_LOGIC;
           Q : out STD_LOGIC;
           Qn : out STD_LOGIC);
end DFF_RS;

architecture Behavioral of DFF_RS is

begin


process(CLK, Set, Reset)
begin
    if (CLK'event and CLK = '1') then
        Q <= D;
        Qn <= not(D);
    end if;
    if (Set = '1') then
        Q <= '1';
        Qn <= '0';
    end if;
    if (Reset = '1') then
        Q <= '0';
        Qn <= '1';
    end if;
end process;


end Behavioral;
