cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6138"
  sha256 arm:   "e54fd66691c360555b92c02d14a364c371b0120cdcf37e84213e157290828a38",
         intel: "c0ee9185bfad6c434bcd8501c39357934b7769b426766368f5bf2d5e3722eee5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
