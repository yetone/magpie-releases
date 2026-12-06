cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5824"
  sha256 arm:   "417cd024aa2690e93aeb87d0214d26c79dcdab3b58511cb78a656aa4894654c6",
         intel: "6e92b664d57e7dbb2c8695cce6acf6d259d64b026b9807ecc18a8bc491015d3f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
