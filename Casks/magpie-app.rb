cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5658"
  sha256 arm:   "ce025ec9b68ffddac0eaabdc3233a5fd94e1b3c932607d44a875c73c4893620c",
         intel: "5e15f828abb52f53e65089deb0ad270f9767bb886bc95cd2acb9ca7e75750f23"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
