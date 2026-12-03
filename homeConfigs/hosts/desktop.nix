{ lib, pkgs, config, ... }:

{
  programs.waybar.settings.mainBar.temperature.thermal-zone = 2;

  wayland.windowManager.hyprland.settings = {
    monitor = [
      { output = "desc:Dell Inc. DELL P2217H RH81R857449B"; mode = "1920x1080@60Hz"; position = "0x-1080"; scale="auto"; }
	    { output = "desc:iiyama Corporation PLE2283H 1156183162032"; mode = "1920x1080@60Hz"; position = "0x0"; scale = "auto"; }
	    { output = "desc:Ancor Communications Inc ASUS VP228 L9LMTF225219"; mode = "1920x1080@60.00Hz"; position = "1920x0"; scale =  "auto"; }
	    { output = "desc:Philips Consumer Electronics Company PHL 247E6 ZQ01637004445"; mode = "1920x1080@60.00Hz"; position = "-1920x0"; scale = "auto"; }
    ];

	  workspace_rule = [
      { workspace = "2"; monitor = "desc:Dell Inc. DELL P2217H RH81R857449B";}
	    { workspace = "1"; monitor = "desc:iiyama Corporation PLE2283H 1156183162032"; default = true; }
	    { workspace = "4"; monitor = "desc:Ancor Communications Inc ASUS VP228 L9LMTF225219"; }
	    { workspace = "3"; monitor = "desc:Philips Consumer Electronics Company PHL 247E6 ZQ01637004445"; }
	  ];

	  env = [
	  	{ _args = [ "AQ_DRM_DEVICES" "/dev/dri/intel_card:/dev/dri/nvidia_card" ];}
	  	{ _args = [ "LIBVA_DRIVER_NAME" "nvidia" ];}
	  	{ _args = [ "__GLX_VENDOR_LIBRARY_NAME" "nvidia" ];}
	  ];

    config = {
      cursor.no_hardware_cursors = true;
	    misc.vrr = 1;
    };
  };
  services.hypridle.enable = lib.mkForce false;
  home.packages = with pkgs;[ wireshark ];
}
