----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 28.11.2025 22:00:33
-- Design Name: 
-- Module Name: inverter_tb - Behavioral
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
use IEEE.STD_LOGIC_1164.all;
use IEEE.NUMERIC_STD.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;   

entity inverter_tb is
end entity;

architecture tb of inverter_tb is

  -- DUT signals
  signal clk         : std_logic                     := '0';
  signal reset       : std_logic                     := '1';
  signal count_sync  : std_logic_vector(31 downto 0) := (others => '0');
  signal count_async : std_logic_vector(31 downto 0) := (others => '0');

  -- Constant for clock 
  constant CLK_PERIOD : time := 10 ns;

begin

  -- Instantiate DUT
  uut : entity work.my_counter
    port map
    (
      clk         => clk,
      reset       => reset,
      count_sync  => count_sync,
      count_async => count_async
    );

  clk_process : process
  begin
    while true loop
      clk <= not clk;
      wait for CLK_PERIOD / 2;
    end loop;
  end process;

  -- Stimulus process
  stim_proc : process
  begin
    -- Initial value
    reset <= '1';

    wait for CLK_PERIOD * 3;
    reset <= '0';

    wait for (CLK_PERIOD * 150) + 3 ns;
    reset <= '1';

    -- End simulation
    wait;
  end process;

end architecture tb;
