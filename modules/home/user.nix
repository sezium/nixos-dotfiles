{ stateVersion, user, ... }: {

  home = {
    username = user;
    homeDirectory = "/home/${user}";
    inherit stateVersion;
  };

}
