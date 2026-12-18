{
  config,
  pkgs,
  inputs,
  ...
}: {
  programs.fzf = {
    fuzzyCompletion = true;
    keybindings = true;
  };
  programs.direnv.enable = true;
  programs.zoxide.enable = true;
  programs.starship = {
    enable = true;
    settings = {
      add_newline = false;
      command_timeout = 1300;
      scan_timeout = 50;
      format = "$nix_shell$nodejs$lua$golang$rust$php$git_branch$git_commit$git_state$git_status\n$username$hostname$directory$character";
      character = {
        success_symbol = "[](bold green) ";
        error_symbol = "[✗](bold red) ";
      };
    };
  };
  programs.zsh = {
    enable = true;
    ohMyZsh = {
      enable = true;
      plugins = [
        "git"
        "direnv"
      ];
    };
    enableCompletion = true;
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      edit = "sudo -e";
      vim = "nyanovim";
      update = "sudo nixos-rebuild switch --flake ~/nixos-config#nixos";
    };

    histSize = 9999;
    histFile = "$HOME/.zsh_history";
    setOptions = [
      "HIST_IGNORE_ALL_DUPS"
      "HIST_SAVE_NO_DUPS"
      "HIST_FIND_NO_DUPS"
    ];
  };
}
