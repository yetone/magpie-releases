cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7883"
  sha256 arm:   "f80d5041ca964af5d362ec8e073bc296e87abc5ec36bcfcada6bdbffddd757cb",
         intel: "25b9d20b5f13dd51bae36c65e71b6bef297850e2dbccc404b69a5b3a102d925c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
