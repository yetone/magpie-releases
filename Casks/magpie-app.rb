cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5632"
  sha256 arm:   "9b33c5a323e02cb430f3947e2977c7dfc65059494dee07f1c1dee94b7a1794e1",
         intel: "c5ca3c1b48d9ab4dc3170771013b949eb175c2587019494921032e00a6849185"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
