cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6915"
  sha256 arm:   "f31fe8149ca612f28dec4e2e24a50f7075f12edf57bc359820e2984efab9d584",
         intel: "4d23d3ea587780bb4a7dd234444eb194a7123a38d665d34937cbe7a660b4d287"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
