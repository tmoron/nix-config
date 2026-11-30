{ lib, pkgs, config, ... }:

{
  programs.waybar.settings.mainBar.temperature.thermal-zone = 2;

  wayland.windowManager.hyprland.settings = {
    monitor = [
      { output = "DP-2"; mode = "1920x1080@60Hz"; position = "0x-1080"; scale="auto"; }
	    { output = "HDMI-A-3"; mode = "1920x1080@60Hz"; position = "0x0"; scale = "auto"; }
	    { output = "DP-3"; mode = "1920x1080@60.00Hz"; position = "1920x0"; scale =  "auto"; }
	    { output = "HDMI-A-1"; mode = "1920x1080@60.00Hz"; position = "-1920x0"; scale = "auto"; }
    ];

	  workspace_rule = [
      { workspace = "2"; monitor = "DP-2";}
	    { workspace = "1"; monitor = "HDMI-A-3"; default = true; }
	    { workspace = "4"; monitor = "DP-3"; }
	    { workspace = "3"; monitor = "HDMI-A-1"; }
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
