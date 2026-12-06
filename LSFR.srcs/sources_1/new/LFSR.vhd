----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 23.11.2026 14:59:57
-- Design Name: 
-- Module Name: LFSR - Behavioral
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

entity LFSR is
  Port ( 
    CLK : in std_logic;
    START : in std_logic;
    S : out std_logic_vector(7 downto 0)
  );
end LFSR;

architecture Behavioral of LFSR is

component DFF_RS 
    Port ( 
       D : in  STD_LOGIC;
       Set : in  STD_LOGIC;
       Reset : in  STD_LOGIC;
       CLK : in  STD_LOGIC;
       Q : out STD_LOGIC;
       Qn : out STD_LOGIC
    );
end component;

signal F,Fn : std_logic_vector(7 downto 0);
signal R,START_N : std_logic;

begin

START_N <= not START;
R       <= F(7) xor F(2);

B0 : DFF_RS port map (
    D     => R,
    Set   => START_N,
    Reset => '0',
    CLK   => CLK,
    Q     => F(0),
    Qn    => Fn(0)
);

GEN_LFSR : for i in 1 to 7 generate
    B_i : DFF_RS port map (
        D     => F(i - 1),
        Set   => '0',
        Reset => START_N,
        CLK   => CLK,
        Q     => F(i),
        Qn    => Fn(i)
    );
end generate GEN_LFSR;

S <= F;
    
end Behavioral;
