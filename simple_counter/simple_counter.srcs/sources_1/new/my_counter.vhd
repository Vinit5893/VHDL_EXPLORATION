----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 28.11.2025 21:47:37
-- Design Name: 
-- Module Name: my_counter - Behavioral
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

entity my_counter is
  port (
    clk         : in std_logic;
    reset       : in std_logic;
    count_sync  : out std_logic_vector(31 downto 0);
    count_async : out std_logic_vector(31 downto 0)
  );
end my_counter;

architecture Behavioral of my_counter is

  signal count_async_reg : unsigned(31 downto 0) := (others => '0');
  signal count_sync_reg  : unsigned(31 downto 0) := (others => '0');

begin

  -- synchronous counter
  process (clk)
  begin
    if rising_edge(clk) then
      if reset = '1' then
        count_sync_reg <= (others => '0');
      else
        count_sync_reg <= count_sync_reg + 1;
      end if;
    end if;
  end process;

  -- asynchronous reset counter
  process (clk, reset)
  begin
    if reset = '1' then
      count_async_reg <= (others => '0');
    elsif (count_async_reg = 50) then
      count_async_reg <= (others => '0');
    elsif rising_edge(clk) then
      count_async_reg <= count_async_reg + 1;
    end if;
  end process;

  count_sync  <= std_logic_vector(count_sync_reg);
  count_async <= std_logic_vector(count_async_reg);

end Behavioral;
