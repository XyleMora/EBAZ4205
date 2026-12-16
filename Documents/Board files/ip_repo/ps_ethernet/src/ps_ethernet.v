// EBAZ4205 full-duplex 10/100 MII wiring for a Zynq-7000 GEM in EMIO mode.
// The PHY supplies both clocks. The PS handles the 10/100 data rate.
module ps_ethernet (
    input  wire [7:0] ps_txd,
    input  wire ps_tx_en, ps_tx_er,
    output wire [7:0] ps_rxd,
    output wire ps_rx_dv, ps_rx_er, ps_col, ps_crs, ps_rx_clk, ps_tx_clk,
    input  wire ps_mdc, ps_mdio_o, ps_mdio_t,
    output wire ps_mdio_i,
    output wire [3:0] phy_txd,
    output wire phy_tx_en,
    input  wire [3:0] phy_rxd,
    input  wire phy_rx_dv, phy_rx_clk, phy_tx_clk,
    output wire phy_mdc, phy_mdio_o, phy_mdio_t,
    input  wire phy_mdio_i
);
    assign phy_txd = ps_txd[3:0];
    assign phy_tx_en = ps_tx_en;
    assign ps_rxd = {4'b0000, phy_rxd};
    assign ps_rx_dv = phy_rx_dv;
    assign ps_rx_clk = phy_rx_clk;
    assign ps_tx_clk = phy_tx_clk;
    // The reference design has no PHY error or collision signals.
    // ps_tx_er has no corresponding output on the board.
    assign ps_rx_er = 1'b0;
    assign ps_col = 1'b0;
    assign ps_crs = 1'b0;
    // Vivado inserts the bidirectional buffer in the external MDIO wrapper.
    assign phy_mdc = ps_mdc;
    assign phy_mdio_o = ps_mdio_o;
    assign phy_mdio_t = ps_mdio_t;
    assign ps_mdio_i = phy_mdio_i;
endmodule
