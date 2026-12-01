cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5236"
  sha256 arm:   "7d978865f9202b98ffca0ec8ebd402bea4b5fa8afd98f9c325bfdd84dd23ee3c",
         intel: "d0cc844fcd39a4917885ce729caaafcc4ab7546e46db710f578368da313bdc91"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
