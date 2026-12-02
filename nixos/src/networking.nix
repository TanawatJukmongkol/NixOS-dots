{
  ...
} : {
  networking = {
    networkmanager = {
      enable = true;
    };
    firewall = {
      allowedTCPPorts = [ 53 6969 ];
      allowedUDPPorts = [ 53 6969 ];
      allowedTCPPortRanges = [
        { from = 1000; to = 65535; }
      ];
      allowedUDPPortRanges = [
        { from = 1000; to = 65535; }
      ];
    };
    nameservers = [ "9.9.9.9" "1.1.1.1" ];
  };
  services.resolved = {
    enable = true;
    settings.Resolve = {
      DNSSEC = "true";
      DNSOverTLS = "true";
    };
  };
}
