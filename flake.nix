{
        description = "yt-dlp upstream";

        inputs = {
                nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
                flake-utils.url = "github:numtide/flake-utils";
                yt-dlp-src = {
                        url = "github:yt-dlp/yt-dlp";
                        flake = false;
                };
        };

        outputs = { self, nixpkgs, flake-utils, yt-dlp }: flake-utils.lib.eachDefaultSystem (system:
                let
                        pkgs = nixpkgs.legacyPackages.${system};

                        yt-dlp = pkgs.python3Packages.buildPythonApplication {
                                pname = "yt-dlp";
                                version = "latest";
                                src = yt-dlp-src;

                                propagatedBuildInputs = with python3Packages; [
                                        brotli
                                        certifi
                                        mutagen
                                        pycryptodomex
                                        websocket
                                        requests
                                ];

                                docheck = false;
                        };
                in
                {
                        packages.default = yt-dlp;
                        apps.default = {
                                type = "app";
                                program = "${yt-dlp}/bin/yt-dlp";
                        };
                }
        );
}
