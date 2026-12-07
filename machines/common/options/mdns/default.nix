{
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    settings = {
      reflector = {
        enable-reflector = true;
      };
      publish = {
        disable-publishing = false;
        publish-addresses = true;
      };
    };
  };
}
