{
  description = "Dotfile dependencies";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config = {
            allowUnfree = true;
          };
        };

      in
      {
        packages.default = pkgs.symlinkJoin {
          name = "dotfile-pkgs";
          paths = with pkgs; [
            kitty
            hello
            fastfetch

            # cli utils
            awscli2
            terraform
            coreutils
            openssh
            inetutils
            age
            git
            delta                       # for lazygit diff rendering
            gh
            chezmoi
            tree
            jq                          # used in yabai
            gnutar
            ripgrep
            fd
            jellyfin-ffmpeg
            postgresql
            claude-code
            yt-dlp
            ffmpeg
            pandoc
            tectonic
            poppler-utils

            # zsh config deps
            zsh
            direnv
            nix-direnv
            oh-my-zsh
            zsh-powerlevel10k

            # nvim config deps
            neovim
            fzf                         # for telescope.nvim
            unzip                       # for telescope.nvim and fzf
            lazygit                     # for lazygit.nvim
            libgcc                      # for c-family lsps
            gnumake                     # for c-family lsps
            nodejs_22                   # for js-family lsps
            python3                     # for pyright
            uv
            python312Packages.pip       # for pyright
            cargo                       # for nix lsp
            rustc
            zls
            go

            # tmux config deps
            tmux
            tmuxPlugins.continuum       # includes tmux resurrect

            # rbw deps
            rbw
            pinentry-tty

            supabase-cli
          ];
        };
      });
}
