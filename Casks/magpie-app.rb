cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5779"
  sha256 arm:   "9015d922d70901650de4efe15f4a9d0001dc060d96ca0228b04c21709565218e",
         intel: "698daec1b93a6e813ac4e3cf616058e86b44aede57a275b5b436c46d54ad50da"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
