{ apps, lib, ... }:
let
  assoc = desktop: types: lib.genAttrs types (_: desktop);
in
{
  xdg.mime = {
    enable = true;
    defaultApplications =
      assoc apps.desktop.browser [ "text/html" "x-scheme-handler/http" "x-scheme-handler/https" "x-scheme-handler/about" "x-scheme-handler/unknown" ]
      // assoc apps.desktop.image [ "image/png" "image/jpeg" "image/gif" "image/svg+xml" ]
      // assoc apps.desktop.media [ "video/mp4" "video/x-matroska" "audio/mpeg" "audio/ogg" ]
      // assoc apps.desktop.pdf [ "application/pdf" ]
      // assoc apps.desktop.fileManager [ "inode/directory" ];
  };
}
