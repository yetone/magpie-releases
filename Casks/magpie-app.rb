cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8258"
  sha256 arm:   "edc33275e274226caa3f2fdf12be912eb604eb646f29daec9892f97a04e794e3",
         intel: "52246c968bd554f7cb03181c144ae1090b7396105024cbb93ab9673aa48ae338"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
