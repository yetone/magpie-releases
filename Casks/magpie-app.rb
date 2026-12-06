cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5808"
  sha256 arm:   "88f3bf66c2357aee78c66298c68f30b2267e615af9cbdfb5bb2d8f209eda90fd",
         intel: "4d8d1f0142de21d6585309496106cb0ff2b261d712e698192130ee58a8169c62"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
