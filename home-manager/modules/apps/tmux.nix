{ config, ... }:
let
  c = config.theme.colors;
in
{
  programs.tmux = {
    enable = true;
    baseIndex = 1;
    mouse = true;
    escapeTime = 0;
    keyMode = "vi";
    terminal = "tmux-256color";

    extraConfig = ''
      set -g default-terminal "tmux-256color"
      set -as terminal-features ",kitty*:RGB"
      set -g allow-passthrough on

      # Status bar (generated from the palette so light mode works too).
      set -g status-style "bg=${c.mantle},fg=${c.text}"
      set -g status-left-length 30
      set -g status-right-length 60
      set -g status-left "#[bg=${c.accent},fg=${c.base},bold] #S "
      set -g status-right "#[fg=${c.overlay}] %H:%M "
      set -g window-status-format " #I:#W "
      set -g window-status-current-format "#[bg=${c.surface},fg=${c.text},bold] #I:#W "
      set -g pane-border-style "fg=${c.surface}"
      set -g pane-active-border-style "fg=${c.accent}"

      bind C-p previous-window
      bind C-n next-window

      bind -n M-1 select-window -t 1
      bind -n M-2 select-window -t 2
      bind -n M-3 select-window -t 3
      bind -n M-4 select-window -t 4
      bind -n M-5 select-window -t 5
      bind -n M-6 select-window -t 6
      bind -n M-7 select-window -t 7
      bind -n M-8 select-window -t 8
      bind -n M-9 select-window -t 9

      bind -n M-Left select-pane -L
      bind -n M-Right select-pane -R
      bind -n M-Up select-pane -U
      bind -n M-Down select-pane -D

      bind -n M-S-Left resize-pane -L 5
      bind -n M-S-Right resize-pane -R 5
      bind -n M-S-Up resize-pane -U 3
      bind -n M-S-Down resize-pane -D 3

      bind -n M-s split-window -v
      bind -n M-v split-window -h
      bind -n M-Enter new-window
      bind -n M-c kill-pane
      bind -n M-q kill-window
      bind -n M-Q kill-session
    '';
  };
}
