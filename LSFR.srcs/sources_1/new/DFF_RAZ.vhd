----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 23.11.2026 13:39:24
-- Design Name: 
-- Module Name: DFF_RAZ - Behavioral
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

entity DFF_RAZ is
    Port ( D : in STD_LOGIC;
           CLK : in STD_LOGIC;
           RAZ : in STD_LOGIC;
           Q : out STD_LOGIC;
           Qn : out STD_LOGIC);
end DFF_RAZ;

architecture Behavioral of DFF_RAZ is

begin

process(CLK)
begin
    if (CLK'event and CLK = '1') then
        if (RAZ = '0') then
            Q <= D;
            Qn <= not(D);
        else
            Q <= '0';
            Qn <= '1';
        end if;
    end if;
end process;

end Behavioral;
