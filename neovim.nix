{pkgs, lib, ...}:

{
    # I saw a gawsdf asdfv 
    programs.nvf.enable = true;
    programs.nvf.settings.vim = {
        options = {
            tabstop = 4;
            shiftwidth = 0;
        };
        viAlias = true;
        vimAlias = true;
        theme = {
            enable = true;
            name = "gruvbox";
            style = "dark";
        };

        autocomplete.nvim-cmp = {
            enable = true;
            sources.nvim-cmp = "[spell, cmp-path, nvim-lsp, path, buffer, cmp_lsp_rs]";            
        };

        keymaps = [
            {
                key = "<leader>m";
                mode = "n";
                silent = true;
                action = ":!echo hi<CR>";
            }
        ];

        # Shows a menu when pressing <leader>
        binds = {
            whichKey.enable = true;
        };

        lsp = {
            enable = true;
        };
        languages = {
            enableTreesitter = true;
            nix.enable = true;
            rust.enable = true;
        };
    };
}
