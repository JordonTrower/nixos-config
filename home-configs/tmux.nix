{ pkgs, ... }:
{
  programs.tmux = {
    sensibleOnTop = true;
    mouse = true;
    plugins = with pkgs; [
      tmuxPlugins.cpu
      {
        plugin = tmuxPlugins.resurrect;
        extraConfig = "set -g @resurrect-strategy-nvim 'session'";
      }
      {
        plugin = tmuxPlugins.continuum;
        extraConfig = ''
          set -g @continuum-restore 'on'
          set -g @continuum-save-interval '15' #minutes
        '';
      }

      tmuxPlugins.better-mouse-mode
      tmuxPlugins.yank
    ];
  };
}
