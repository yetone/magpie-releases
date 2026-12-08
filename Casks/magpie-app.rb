cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5915"
  sha256 arm:   "56297d432158e327ed8ba0c425bc1ec5b597fe3447953f84e1d97e4a31e17bb3",
         intel: "d50ba671a0ffeb62a8e642b9a75527cc92dab3358a3b76408c1e243c8efcb830"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
