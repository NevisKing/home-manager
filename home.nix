{ config, pkgs, sops-nix, ... }:

{
  imports = [
	sops-nix.homeManagerModules.sops
];
  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = "nevis";
  home.homeDirectory = "/home/nevis";

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "25.05"; # Please read the comment before changing.

  # The home.packages option allows you to install Nix packages into your
  # environment.
  home.packages = [
    # # Adds the 'hello' command to your environment. It prints a friendly
    # # "Hello, world!" when run.
    # pkgs.hello

    # # It is sometimes useful to fine-tune packages, for example, by applying
    # # overrides. You can do that directly here, just don't forget the
    # # parentheses. Maybe you want to install Nerd Fonts with a limited number of
    # # fonts?
    # (pkgs.nerdfonts.override { fonts = [ "FantasqueSansMono" ]; })

    # # You can also create simple shell scripts directly inside your
    # # configuration. For example, this adds a command 'my-hello' to your
    # # environment:
    # (pkgs.writeShellScriptBin "my-hello" ''
    #   echo "Hello, ${config.home.username}!"
    # '')
  ];

  # Home Manager is pretty good at managing dotfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.file = {
    # # Building this configuration will create a copy of 'dotfiles/screenrc' in
    # # the Nix store. Activating the configuration will then make '~/.screenrc' a
    # # symlink to the Nix store copy.
    # ".screenrc".source = dotfiles/screenrc;

    # # You can also set the file content immediately.
    # ".gradle/gradle.properties".text = ''
    #   org.gradle.console=verbose
    #   org.gradle.daemon.idletimeout=3600000
    # '';
  };

  # Home Manager can also manage your environment variables through
  # 'home.sessionVariables'. These will be explicitly sourced when using a
  # shell provided by Home Manager. If you don't want to manage your shell
  # through Home Manager then you have to manually source 'hm-session-vars.sh'
  # located at either
  #
  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  /etc/profiles/per-user/nevis/etc/profile.d/hm-session-vars.sh
  #
  home.sessionVariables = {
    # EDITOR = "emacs";
  };

  programs.zsh = {
	  enable = true;
	  autosuggestion.enable = true;
	  enableCompletion = true;
	  envExtra = ''
		  export ummm="this"
		  '';
  };
  programs.firefox = {
	  enable = true;
		policies = {
    AutofillAddressEnabled = false;
    AutofillCreditCardEnabled = false;
    DisableFirefoxStudies = true;
    DisableFirefoxAccounts = false;
    DisableFirefoxSuggest = true;
    DisableFormHistory = true;
    DisablePocket = true;
    DisableTelemetry = true;
    DontCheckDefaultBrowser = true;
    DNSOverHTTPS = {
      Enabled = true;
      ProviderURL = "https://extended.dns.mullvad.net/dns-query";
      Locked = true;
      Fallback = false;
    };
    Homepage = {
      URL = "chrome://browser/content/blanktab.html";
      StartPage = "previous-session";
    };
    HttpsOnlyMode = "enabled";

    NewTabPage = false;
    OfferToSaveLogins = false;
    OverrideFirstRunPage = "";
    PictureInPicture = {
      Enabled = false;
      Locked = true;
    };
    SearchBar = "unified";
    ShowHomeButton = false;
    TranslateEnabled = false;

    # Ref: https://discourse.nixos.org/t/declare-firefox-extensions-and-settings/36265/17
    # To add additional extensions, use one of these methods
    # 1. Download add-on manually and view about:debugging#/runtime/this-firefox
    # 2. Check about:support
    # 3. find it on addons.mozilla.org, find
    #   the short ID in the url (like https://addons.mozilla.org/en-US/firefox/addon/!SHORT_ID!/)
    #   Then, download the XPI by filling it in to the install_url template, unzip it,
    #   run `jq .browser_specific_settings.gecko.id manifest.json` or
    #   `jq .applications.gecko.id manifest.json` to get the UUID

    ExtensionSettings =
      let
        extension = shortId: uuid: {
          name = uuid;
          value = {
            install_url = "https://addons.mozilla.org/en-US/firefox/downloads/latest/${shortId}/latest.xpi";
            installation_mode = "normal_installed";
          };
        };
      in
      builtins.listToAttrs [
        (extension "ublock-origin" "uBlock0@raymondhill.net")
        (extension "libredirect" "7esoorv3@alefvanoon.anonaddy.me")
        (extension "istilldontcareaboutcookies" "idcac-pub@guus.ninja")
        (extension "popupoff" "{154cddeb-4c8b-4627-a478-c7e5b427ffdf}")
      ];
  };
	  profiles = {
		  "user" = {
			  id = 0;
			  isDefault = true;

        search = {
           force = true;
           default = "Kagi";
        
           engines = {
        
             "Kagi" = {
               urls = [
                 {
                   template = "https://kagi.com/search?";
                   params = [
                     {
                       name = "q";
                       value = "{searchTerms}";
                     }
                   ];
                 }
               ];
             };
        }; 
     };
        search.engines = {
          "Nix Packages" = {
            urls = [{
              template = "https://search.nixos.org/packages";
              params = [
                { name = "query"; value = "{searchTerms}"; }
              ];
            }];
            icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
            definedAliases = [ "@np" ];
          };
          "Nix Options" = {
            definedAliases = [ "@no" ];
            urls = [{
              template = "https://search.nixos.org/options";
              params = [
                { name = "query"; value = "{searchTerms}"; }
              ];
            }];
          };
        };
      };
    };
};
  programs.git = {
	enable = true;
settings = {
user = {
	name = "Nevis King";
	email = "nevisdontforget@gmail.com";

};
	init.defaultBranch = "main";
};
};

  programs.ssh.enable = true;
  programs.ssh.matchBlocks = {
  "server" = {
  hostname = builtins.readFile /run/secrets/serverIp;
};
};

 


  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
