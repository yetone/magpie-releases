cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6563"
  sha256 arm:   "576336a91a859cfa2d977664d2ebc0710d82595040c63cfa620a60422dbdfcd8",
         intel: "80e9358ab79150231482820d4c2dbb346179a430e066bdd3b12a154d2364532f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
