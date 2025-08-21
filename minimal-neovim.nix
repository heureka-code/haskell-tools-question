{
    pkgs,
    config,
    ...
}: {
    programs.neovim = {
        enable = true;
        defaultEditor = true;

        viAlias = true;
        vimAlias = true;
        vimdiffAlias = true;

        extraLuaConfig = "";

        plugins = let
            v = pkgs.vimPlugins;
            luaConfig = plug: filename: {
                plugin = plug;
                config = ''
                    require("plugin.${filename}");
                '';
                type = "lua";
            };
        in [
            # (luaConfig v.haskell-tools-nvim "haskell-tools")
        ];
        extraPackages = with pkgs; [
            haskell-language-server
            haskellPackages.ghci-dap
            haskellPackages.haskell-debug-adapter
            haskellPackages.fast-tags
            haskellPackages.hoogle

            xclip
            wl-clipboard
            luajitPackages.lua-lsp

            nodejs
            tree-sitter

            lua-language-server
            ghc
            nixd
            nixfmt-classic
        ];
    };

    # or copy content to ~/.config/nvim without this function
    home.file."./.config/nvim".source = config.lib.my.mkMutableSymlink ./nvim-minimal;
}
