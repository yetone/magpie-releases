cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7599"
  sha256 arm:   "a14a741a27d0cdcaa725ac07b605df6daadeece0aecddaf463dfb0d94bb3e1f8",
         intel: "4a82958e403df28175da161066a7e2d842dacecec72b9ebeece17e05587cf204"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
