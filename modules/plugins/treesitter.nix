{ ... }:
{
  config.flake.modules.nixvim.treesitter = { config, pkgs, ... }: {

    # treesitter
    plugins.treesitter = {
      enable = true;

      languageRegister.json = "jsonc";

      # lua, vim, vimdoc, markdown, markdown_inline are bundled by neovim 0.12+
      # installing them via nixpkgs puts older parsers first in runtimepath,
      # overriding neovim's newer bundled parsers and breaking bundled queries
      grammarPackages = (with config.plugins.treesitter.package.builtGrammars; [
        bash
        c
        diff
        gitattributes
        gitcommit
        git_config
        gitignore
        git_rebase
        go
        json
        nix
        python
        r
        rnoweb
        regex
        sql
        ssh_config
        yaml
      ]) ++ [
        (pkgs.tree-sitter.buildGrammar {
          language = "tmux";
          version = "0.0.0+rev=0252ecd";
          src = pkgs.fetchFromGitHub {
            owner = "Freed-Wu";
            repo = "tree-sitter-tmux";
            rev = "0252ecd080016e45e6305ef1a943388f5ae2f4b4";
            hash = "sha256-8f78qYxqoiOAnl3HzEbF4Rci3rFy0SnELoU+QP7pUlk=";
          };
        })
      ];

      settings = {
        highlight.enable = true;
      };
    };

    plugins.treesitter-textobjects = {
      enable = true;
      settings = {
        select = {
          lookahead = true;
        };
      };
    };

    keymaps = [
      {
        mode = [ "x" "o" ];
        key = "af";
        action.__raw = ''
          function()
            require("nvim-treesitter-textobjects.select").select_textobject("@function.outer", "textobjects")
          end
        '';
        options.desc = "Select outer function";
      }
      {
        mode = [ "x" "o" ];
        key = "if";
        action.__raw = ''
          function()
            require("nvim-treesitter-textobjects.select").select_textobject("@function.inner", "textobjects")
          end
        '';
        options.desc = "Select inner function";
      }
      {
        mode = [ "x" "o" ];
        key = "ac";
        action.__raw = ''
          function()
            require("nvim-treesitter-textobjects.select").select_textobject("@class.outer", "textobjects")
          end
        '';
        options.desc = "Select outer class";
      }
      {
        mode = [ "x" "o" ];
        key = "ic";
        action.__raw = ''
          function()
            require("nvim-treesitter-textobjects.select").select_textobject("@class.inner", "textobjects")
          end
        '';
        options.desc = "Select inner class";
      }
    ];

  };
}
