cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6405"
  sha256 arm:   "8ea1de1b6d785e9b7888ee1a25e12a45984e8b47732fc9026077138d4d5fe54d",
         intel: "ff383826e5ff6e975f7fb544a3ba8c609d03a1bff9028203db1d6b6b7161edfe"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
