cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7024"
  sha256 arm:   "1e7c7287ca2343a2986ecc81b9d518f943bbcfb152d0d62b64302ed698ea98c2",
         intel: "23d8a2a5a90d9c2c424719d400bc36149b0a1de904bf15557b99a406f60df525"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
