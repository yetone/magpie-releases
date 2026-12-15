cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6513"
  sha256 arm:   "05a754333fe2566e206c7f4da0c51a3c9f2069109d998cca189a5302f2e0fd1e",
         intel: "7f4ab6591c150e17dbd9e382dd28f06f38c73caa109013cbd9d1099e7d597b95"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
