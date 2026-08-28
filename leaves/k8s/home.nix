{
  config,
  lib,
  pkgs,
  ...
}:
let
  installKrewPlugins = pkgs.writeShellApplication {
    name = "install-krew-plugins";
    runtimeInputs = [ pkgs.krew ];
    text = builtins.readFile ./install-krew-plugins.sh;
  };
in
{
  config = lib.mkIf config.myFeatures.k8s.enable {
    home.packages =
      (with pkgs; [
        argocd
        fluxcd
        gomplate
        helm-docs
        k9s
        kcl
        kcl-language-server
        kind
        krew
        kubeconform
        kubectl
        kubernetes-helm
        kustomize
      ])
      ++ [ installKrewPlugins ];
    programs.k9s = {
      enable = true;
      settings.k9s = {
        refreshRate = 2;
        maxConnRetry = 5;
        readOnly = false;
        ui = {
          enableMouse = false;
          headless = false;
          logoless = false;
          crumbsless = false;
          reactive = false;
          noIcons = false;
        };
        logger = {
          tail = 100;
          buffer = 5000;
          sinceSeconds = -1;
          textWrap = false;
          disableAutoscroll = false;
          showTime = false;
        };
        thresholds = {
          cpu = {
            critical = 90;
            warn = 70;
          };
          memory = {
            critical = 90;
            warn = 70;
          };
        };
      };
      aliases.aliases = {
        dp = "deployments";
        sec = "v1/secrets";
        jo = "jobs";
        cr = "clusterroles";
        crb = "clusterrolebindings";
        ro = "roles";
        rb = "rolebindings";
        np = "networkpolicies";
      };
    };
    xdg.configFile = {
      "k9s/plugins.yaml".text = ''
        plugins:
          edit-secret:
            shortCut: Ctrl-X
            confirm: false
            description: Edit Decoded Secret
            scopes: [secrets]
            command: kubectl
            background: false
            args: [modify-secret, --namespace, $NAMESPACE, --context, $CONTEXT, $NAME]
          ssh-node:
            shortCut: s
            description: Connect to node
            scopes: [nodes]
            command: bash
            background: false
            args:
              - -lc
              - '"''${XDG_CONFIG_HOME:-$HOME/.config}/k9s/scripts/ssh-node.sh" "$CONTEXT" "$NAME"'
      '';
      "k9s/scripts/ssh-node.sh" = {
        executable = true;
        text = ''
          #!/usr/bin/env bash
          set -euo pipefail
          LOG_DIR="''${XDG_STATE_HOME:-$HOME/.local/state}/k9s"
          LOG_FILE="$LOG_DIR/ssh-node.log"
          mkdir -p "$LOG_DIR"
          log() { printf '%s %s\n' "$(date -Is)" "$*" >>"$LOG_FILE"; }
          exec 2> >(while IFS= read -r line; do log "ERR: $line"; done)
          CTX="''${1:?usage: ssh-node.sh <context> <node-name>}"
          NODE_NAME="''${2:?usage: ssh-node.sh <context> <node-name>}"
          SSH_HOST=jump
          ssh -G "$SSH_HOST" >/dev/null 2>&1 || { echo "Missing SSH Host $SSH_HOST configuration" >&2; exit 1; }
          ip=$(kubectl --context "$CTX" get node "$NODE_NAME" -o jsonpath='{range .status.addresses[?(@.type=="InternalIP")]}{.address}{"\n"}{end}{.status.addresses[0].address}' | awk 'NF{print;exit}' || true)
          [ -n "$ip" ] || { echo "Failed to resolve IP for $NODE_NAME" >&2; exit 1; }
          remote_cmd="ssh-keygen -R '$ip' >/dev/null 2>&1 || true; ssh -i ~/.ssh/id_ecdsa.ansible_admin -o StrictHostKeyChecking=no ansible_admin@$ip"
          log "context=$CTX node=$NODE_NAME ip=$ip"
          exec ssh -tt -o StrictHostKeyChecking=no "$SSH_HOST" "$remote_cmd"
        '';
      };
    };
  };
}
