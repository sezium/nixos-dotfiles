{ pkgs, ... }:

let
  vimPlugins = with pkgs.vimPlugins; [
    vim-plug
    fzf-vim
    vim-airline
    nerdtree
    vim-fugitive
    coc-nvim
    vim-wayland-clipboard
  ];
in {
  home.packages = with pkgs; [
    nodejs
    clang-tools
  ];

  programs.bash.enable = true; # cosi' anche ckitty eredita l'alias
  # "vi": vim minimale senza plugin; il percorso punta al file nel Nix store
  home.shellAliases.vi = "vim -u ${./vim/vi.vimrc}";

  # "vim": configurazione completa (alla prima esecuzione: :CocInstall coc-clangd)
  programs.vim = {
    enable = true;
    plugins = vimPlugins;
    extraConfig = builtins.readFile ./vim/vimrc;
  };
}
