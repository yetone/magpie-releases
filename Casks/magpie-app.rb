cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7025"
  sha256 arm:   "ef3e7d0969cc047597254b3b4b16ce1354ef1a35f508d6ffca18609d34b807da",
         intel: "87cd2a50aff4a837fc7f2145c78461ca639be5fc332126f6802b1208a6f9a5bc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
