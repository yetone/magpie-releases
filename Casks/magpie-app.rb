cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8073"
  sha256 arm:   "ed00974a903bcd7803b79b4070f21f442c677d0b10798d68e715f83968904148",
         intel: "0670acee1bf5fa85de3c3d0e5acf9303a1e4ef1e663f4c9199edd60793212017"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
