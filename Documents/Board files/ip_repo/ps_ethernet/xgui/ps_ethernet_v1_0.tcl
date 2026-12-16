# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  ipgui::add_page $IPINST -name "Page 0"


}

proc update_PARAM_VALUE.MDIO_BOARD_INTERFACE { PARAM_VALUE.MDIO_BOARD_INTERFACE } {
	# Procedure called to update MDIO_BOARD_INTERFACE when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.MDIO_BOARD_INTERFACE { PARAM_VALUE.MDIO_BOARD_INTERFACE } {
	# Procedure called to validate MDIO_BOARD_INTERFACE
	return true
}

proc update_PARAM_VALUE.MII_BOARD_INTERFACE { PARAM_VALUE.MII_BOARD_INTERFACE } {
	# Procedure called to update MII_BOARD_INTERFACE when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.MII_BOARD_INTERFACE { PARAM_VALUE.MII_BOARD_INTERFACE } {
	# Procedure called to validate MII_BOARD_INTERFACE
	return true
}

proc update_PARAM_VALUE.USE_BOARD_FLOW { PARAM_VALUE.USE_BOARD_FLOW } {
	# Procedure called to update USE_BOARD_FLOW when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.USE_BOARD_FLOW { PARAM_VALUE.USE_BOARD_FLOW } {
	# Procedure called to validate USE_BOARD_FLOW
	return true
}


