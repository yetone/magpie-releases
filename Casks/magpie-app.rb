cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5579"
  sha256 arm:   "d53ff5c1ea1611cbd8b8ebee287258ecf42f5f188822206187f03377190c5014",
         intel: "e1cf2c7876a7809dfd6abecd34c64336329671b04caefda1d688a0bc3cb9c102"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
