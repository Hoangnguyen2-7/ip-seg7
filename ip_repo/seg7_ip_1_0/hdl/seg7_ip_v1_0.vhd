library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity seg7_ip_v1_0 is
	generic (
		-- Users to add parameters here

		-- User parameters ends
		-- Do not modify the parameters beyond this line


		-- Parameters of Axi Slave Bus Interface S00_AXI
		C_S00_AXI_DATA_WIDTH	: integer	:= 32;
		C_S00_AXI_ADDR_WIDTH	: integer	:= 4
	);
	port (
		-- Users to add ports here

		-- User ports ends
		-- Do not modify the ports beyond this line


		-- Ports of Axi Slave Bus Interface S00_AXI
		s00_axi_aclk	: in std_logic;
		s00_axi_aresetn	: in std_logic;
		s00_axi_awaddr	: in std_logic_vector(C_S00_AXI_ADDR_WIDTH-1 downto 0);
		s00_axi_awprot	: in std_logic_vector(2 downto 0);
		s00_axi_awvalid	: in std_logic;
		s00_axi_awready	: out std_logic;
		s00_axi_wdata	: in std_logic_vector(C_S00_AXI_DATA_WIDTH-1 downto 0);
		s00_axi_wstrb	: in std_logic_vector((C_S00_AXI_DATA_WIDTH/8)-1 downto 0);
		s00_axi_wvalid	: in std_logic;
		s00_axi_wready	: out std_logic;
		s00_axi_bresp	: out std_logic_vector(1 downto 0);
		s00_axi_bvalid	: out std_logic;
		s00_axi_bready	: in std_logic;
		s00_axi_araddr	: in std_logic_vector(C_S00_AXI_ADDR_WIDTH-1 downto 0);
		s00_axi_arprot	: in std_logic_vector(2 downto 0);
		s00_axi_arvalid	: in std_logic;
		s00_axi_arready	: out std_logic;
		s00_axi_rdata	: out std_logic_vector(C_S00_AXI_DATA_WIDTH-1 downto 0);
		s00_axi_rresp	: out std_logic_vector(1 downto 0);
		s00_axi_rvalid	: out std_logic;
		s00_axi_rready : in std_logic;

led : out std_logic_vector(3 downto 0);
seg : out std_logic_vector(6 downto 0);
an  : out std_logic_vector(1 downto 0)
	);
end seg7_ip_v1_0;

architecture arch_imp of seg7_ip_v1_0 is
signal data_reg : std_logic_vector(7 downto 0)
                 := (others => '0');

signal scan_count : unsigned(15 downto 0)
                    := (others => '0');

signal scan_sel : std_logic := '0';

signal hex_digit : std_logic_vector(3 downto 0);

signal decoded_seg : std_logic_vector(6 downto 0);

	-- component declaration
	component seg7_ip_v1_0_S00_AXI is
		generic (
		C_S_AXI_DATA_WIDTH	: integer	:= 32;
		C_S_AXI_ADDR_WIDTH	: integer	:= 4
		);
		port (
		S_AXI_ACLK	: in std_logic;
		S_AXI_ARESETN	: in std_logic;
		S_AXI_AWADDR	: in std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
		S_AXI_AWPROT	: in std_logic_vector(2 downto 0);
		S_AXI_AWVALID	: in std_logic;
		S_AXI_AWREADY	: out std_logic;
		S_AXI_WDATA	: in std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
		S_AXI_WSTRB	: in std_logic_vector((C_S_AXI_DATA_WIDTH/8)-1 downto 0);
		S_AXI_WVALID	: in std_logic;
		S_AXI_WREADY	: out std_logic;
		S_AXI_BRESP	: out std_logic_vector(1 downto 0);
		S_AXI_BVALID	: out std_logic;
		S_AXI_BREADY	: in std_logic;
		S_AXI_ARADDR	: in std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
		S_AXI_ARPROT	: in std_logic_vector(2 downto 0);
		S_AXI_ARVALID	: in std_logic;
		S_AXI_ARREADY	: out std_logic;
		S_AXI_RDATA	: out std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
		S_AXI_RRESP	: out std_logic_vector(1 downto 0);
		S_AXI_RVALID	: out std_logic;
		S_AXI_RREADY : in std_logic;
DATA_REG : out std_logic_vector(7 downto 0)
		);
	end component seg7_ip_v1_0_S00_AXI;

begin

-- Instantiation of Axi Bus Interface S00_AXI
seg7_ip_v1_0_S00_AXI_inst : seg7_ip_v1_0_S00_AXI
	generic map (
		C_S_AXI_DATA_WIDTH	=> C_S00_AXI_DATA_WIDTH,
		C_S_AXI_ADDR_WIDTH	=> C_S00_AXI_ADDR_WIDTH
	)
	port map (
		S_AXI_ACLK	=> s00_axi_aclk,
		S_AXI_ARESETN	=> s00_axi_aresetn,
		S_AXI_AWADDR	=> s00_axi_awaddr,
		S_AXI_AWPROT	=> s00_axi_awprot,
		S_AXI_AWVALID	=> s00_axi_awvalid,
		S_AXI_AWREADY	=> s00_axi_awready,
		S_AXI_WDATA	=> s00_axi_wdata,
		S_AXI_WSTRB	=> s00_axi_wstrb,
		S_AXI_WVALID	=> s00_axi_wvalid,
		S_AXI_WREADY	=> s00_axi_wready,
		S_AXI_BRESP	=> s00_axi_bresp,
		S_AXI_BVALID	=> s00_axi_bvalid,
		S_AXI_BREADY	=> s00_axi_bready,
		S_AXI_ARADDR	=> s00_axi_araddr,
		S_AXI_ARPROT	=> s00_axi_arprot,
		S_AXI_ARVALID	=> s00_axi_arvalid,
		S_AXI_ARREADY	=> s00_axi_arready,
		S_AXI_RDATA	=> s00_axi_rdata,
		S_AXI_RRESP	=> s00_axi_rresp,
		S_AXI_RVALID	=> s00_axi_rvalid,
		S_AXI_RREADY => s00_axi_rready,
        DATA_REG     => data_reg
	);

	-- Add user logic here

-- Bo dem quet hai chu so LED 7 doan
process(s00_axi_aclk)
begin
    if rising_edge(s00_axi_aclk) then

        if s00_axi_aresetn = '0' then
            scan_count <= (others => '0');
            scan_sel <= '0';

        elsif scan_count = to_unsigned(49999, 16) then
            scan_count <= (others => '0');
            scan_sel <= not scan_sel;

        else
            scan_count <= scan_count + 1;
        end if;

    end if;
end process;

-- Chon chu so hang don vi hoac hang chuc
process(scan_sel, data_reg)
begin
    if scan_sel = '0' then
        hex_digit <= data_reg(3 downto 0);
        an <= "10";
    else
        hex_digit <= data_reg(7 downto 4);
        an <= "01";
    end if;
end process;

-- Giai ma HEX sang LED 7 doan
process(hex_digit)
begin
    case hex_digit is
        when "0000" => decoded_seg <= "1111110";
        when "0001" => decoded_seg <= "0110000";
        when "0010" => decoded_seg <= "1101101";
        when "0011" => decoded_seg <= "1111001";
        when "0100" => decoded_seg <= "0110011";
        when "0101" => decoded_seg <= "1011011";
        when "0110" => decoded_seg <= "1011111";
        when "0111" => decoded_seg <= "1110000";
        when "1000" => decoded_seg <= "1111111";
        when "1001" => decoded_seg <= "1111011";
        when "1010" => decoded_seg <= "1110111";
        when "1011" => decoded_seg <= "0011111";
        when "1100" => decoded_seg <= "1001110";
        when "1101" => decoded_seg <= "0111101";
        when "1110" => decoded_seg <= "1001111";
        when "1111" => decoded_seg <= "1000111";
        when others => decoded_seg <= "0000000";
    end case;
end process;

-- Dua ket qua ra ngoai
seg <= decoded_seg;

-- Hien thi 4 bit thap tren LED don Arty A7
led <= data_reg(3 downto 0);

	-- User logic ends

end arch_imp;
