{pkgs, ...}:
{
  environment.localBinInPath = true;
  environment.systemPackages = with pkgs; [ 
    man-pages 
    man-pages-posix 
    networkmanagerapplet # gui network manager
  ];
}
