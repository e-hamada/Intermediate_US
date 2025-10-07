library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_MISC.ALL;
use ieee.numeric_std.all;

library UNISIM;
use UNISIM.VComponents.all;

library mylib;
use mylib.defBCT.all;
use mylib.defSiTCP.all;
use mylib.defRBCP.all;
use mylib.defCDCM.all;
use mylib.defMikumari.all;
use mylib.defHeartBeatUnit.all;
use mylib.defLaccp.all;

entity toplevel is
  Port (  
    -- System ---------------------------------------------------------------
    PROGB_ON            : out std_logic;
    OSC                 : in std_logic;
    USR_RST             : in std_logic;
    LED                 : out std_logic_vector(4 downto 1);

-- MIKUMARI connector ---------------------------------------------------
    MIKUMARI_SECOND_RXP             : in std_logic;
    MIKUMARI_SECOND_RXN             : in std_logic;
    MIKUMARI_SECOND_TXP             : out std_logic;
    MIKUMARI_SECOND_TXN             : out std_logic;
    MIKUMARI_PRIM_RXP             : in std_logic;
    MIKUMARI_PRIM_RXN             : in std_logic;
    MIKUMARI_PRIM_TXP             : out std_logic;
    MIKUMARI_PRIM_TXN             : out std_logic;    

-- NIM-IO ---------------------------------------------------------------
    NIM_OUT             : out std_logic_vector(6 downto 1);
    
-- SFP ------------------------------------------------------------------
    sfp_refclk_p : in  std_logic;
    sfp_refclk_n : in  std_logic;
    sfp_tx_p     : out std_logic;
    sfp_tx_n     : out std_logic;
    sfp_rx_p     : in  std_logic;
    sfp_rx_n     : in  std_logic               
  );
end toplevel;
  
architecture Behavioral of toplevel is  

    signal clk_sys                  : std_logic;  
    signal independent_clock        : std_logic; 
    signal clk_idelay_REFCLK        : std_logic; 
    signal clk_sys_locked           : std_logic; 
    signal clk_slow                 : std_logic;
    signal clk_fast_TX              : std_logic;
    signal clk_fast_RX              : std_logic;    
    signal mmcm_cdcm_locked_level2  : std_logic;
    signal upstreamOffset           : signed(kWidthLaccpFineOffset-1 downto 0);
    signal PrimReset_fromSiTCP      : std_logic;
    
    --LACCP BUS
    signal    SEC_isReadyInterIn    : std_logic_vector(kMaxNumInterconnect-1 downto 0) := (others => '0');
    signal    SEC_existInterOut     : std_logic_vector(kMaxNumInterconnect-1 downto 0);
    signal    SEC_dataInterIn       : ExtInterType := (others => (others => '0'));
    signal    SEC_validInterIn      : std_logic_vector(kMaxNumInterconnect-1 downto 0) := (others => '0');
    signal    SEC_dataInterOut      : ExtInterType;
    signal    SEC_validInterOut     : std_logic_vector(kMaxNumInterconnect-1 downto 0);    
    signal    PRIM_isReadyInterIn    : std_logic_vector(kMaxNumInterconnect-1 downto 0) := (others => '0');
    signal    PRIM_existInterOut     : std_logic_vector(kMaxNumInterconnect-1 downto 0);
    signal    PRIM_dataInterIn       : ExtInterType := (others => (others => '0'));
    signal    PRIM_validInterIn      : std_logic_vector(kMaxNumInterconnect-1 downto 0) := (others => '0');
    signal    PRIM_dataInterOut      : ExtInterType;
    signal    PRIM_validInterOut     : std_logic_vector(kMaxNumInterconnect-1 downto 0);      
    
    signal    SEC_heartbeatout       : std_logic;
    signal    SEC_isReadyForDaq      : std_logic;


  
    signal LED_SECOND               : std_logic_vector(4 downto 1);
    signal LED_PRIM                 : std_logic_vector(4 downto 1);
    signal NIM_OUT_SECOND           : std_logic_vector(3 downto 1);
    signal NIM_OUT_PRIM             : std_logic_vector(3 downto 1);
  
    component clk_wiz_0
        port (
            clk_sys           : out std_logic;
            independent_clock : out std_logic;
            clk_idelay_REFCLK : out std_logic;
            reset             : in std_logic;
            locked            : out std_logic;
            clk_in1           : in std_logic
        );
    end component;  
  
COMPONENT vio_1
  PORT (
    clk : IN STD_LOGIC;
    probe_in0 : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
    probe_out0 : OUT STD_LOGIC_VECTOR(0 DOWNTO 0) 
  );
END COMPONENT;  
  
begin
  -- ===================================================================================
  -- body
  -- ===================================================================================

  -- Clock------------------------------------------------------------------------------
    u_clk_wiz_0 : clk_wiz_0
    port map (
        clk_sys           => clk_sys,
        independent_clock => independent_clock,
        clk_idelay_REFCLK => clk_idelay_REFCLK,
        reset             => '0',
        locked            => clk_sys_locked,
        clk_in1           => OSC
    );

  u_toplevel_SECOND : entity mylib.toplevel_SECOND
    port map (
      clk_sys     => clk_sys,
      independent_clock => independent_clock,
      clk_idelay_REFCLK => clk_idelay_REFCLK,
      clk_sys_locked => clk_sys_locked,
      clk_slow_out => clk_slow,
      clk_fast_TX_out => clk_fast_TX,
      clk_fast_RX_out => clk_fast_RX,
      mmcm_cdcm_locked_level2_out => mmcm_cdcm_locked_level2,
      PROGB_ON    => PROGB_ON,
      USR_RST     => USR_RST,
      LED         => LED_SECOND,
      PrimReset_fromSiTCP => PrimReset_fromSiTCP,
      fineOffset_out => upstreamOffset,
      SEC_heartbeatout => SEC_heartbeatout,
      SEC_isReadyForDaq => SEC_isReadyForDaq,
      MIKUMARI_RXP => MIKUMARI_SECOND_RXP,
      MIKUMARI_RXN => MIKUMARI_SECOND_RXN,
      MIKUMARI_TXP => MIKUMARI_SECOND_TXP,
      MIKUMARI_TXN => MIKUMARI_SECOND_TXN,
      isReadyInterIn  => SEC_isReadyInterIn,
      existInterOut   => SEC_existInterOut,   
      dataInterIn     => SEC_dataInterIn, 
      validInterIn    => SEC_validInterIn,  
      dataInterOut    => SEC_dataInterOut,   
      validInterOut   => SEC_validInterOut, 
      
      NIM_OUT      => NIM_OUT_SECOND,
      sfp_refclk_p => sfp_refclk_p,
      sfp_refclk_n => sfp_refclk_n,
      sfp_tx_p => sfp_tx_p,
      sfp_tx_n => sfp_tx_n,
      sfp_rx_p => sfp_rx_p,
      sfp_rx_n => sfp_rx_n      
    );  

    
  u_toplevel_PRIM : entity mylib.toplevel_PRIMARY
    port map (
      clk_sys     => clk_sys,
      independent_clock => independent_clock,
      clk_idelay_REFCLK => clk_idelay_REFCLK,
      clk_slow => clk_slow,
      clk_fast_TX => clk_fast_TX,
      clk_fast_RX => clk_fast_RX,
      mmcm_cdcm_locked_level2 => mmcm_cdcm_locked_level2,
      PROGB_ON    => open,
      USR_RST     => USR_RST,
      LED         => LED_PRIM,
      PrimReset_fromSiTCP => PrimReset_fromSiTCP,
      upstreamOffset => upstreamOffset,
      MIKUMARI_RXP => MIKUMARI_PRIM_RXP,
      MIKUMARI_RXN => MIKUMARI_PRIM_RXN,
      MIKUMARI_TXP => MIKUMARI_PRIM_TXP,
      MIKUMARI_TXN => MIKUMARI_PRIM_TXN,
      isReadyInterIn  => PRIM_isReadyInterIn,
      existInterOut   => PRIM_existInterOut,   
      dataInterIn     => PRIM_dataInterIn, 
      validInterIn    => PRIM_validInterIn,  
      dataInterOut    => PRIM_dataInterOut,   
      validInterOut   => PRIM_validInterOut,   
      SEC_heartbeatout => SEC_heartbeatout,  
      SEC_isReadyForDaq => SEC_isReadyForDaq,  
      NIM_OUT      => NIM_OUT_PRIM,
      NIM_IN       => "00"    
    );      
    
------------------------------------------------------------------    
--    LACCP BUS
------------------------------------------------------------------    
    PRIM_isReadyInterIn <= (0 => SEC_existInterOut(0), others => '0');
    SEC_isReadyInterIn <= (0 => PRIM_existInterOut(0), others => '0');
    PRIM_dataInterIn <= (0 => SEC_dataInterOut(0), others => (others => '0'));
    SEC_dataInterIn <= (0 => PRIM_dataInterOut(0), others => (others => '0'));
    PRIM_validInterIn <= (0 => SEC_validInterOut(0), others => '0');
    SEC_validInterIn <= (0 => PRIM_validInterOut(0), others => '0');

-------------------------------------------------------------------    
    LED <= LED_SECOND(3) & LED_SECOND(2) & LED_PRIM(3) & LED_PRIM(2);
    NIM_OUT <= NIM_OUT_SECOND & NIM_OUT_PRIM;
  
end Behavioral;  
  
