{
    programs = {
        zsh = {
            enable = true;
            oh-my-zsh = {
                enable = true;
                theme = "skaro";
                plugins = [
                    "git"
                    "npm"
                    "node"
                    "rust"
                    "history"
                ];
            };
            shellAliases = {
                cls = "clear";

                ga = "git add";
                gc = "git commit";
                gp = "git push";
            };
        };
    };
}
