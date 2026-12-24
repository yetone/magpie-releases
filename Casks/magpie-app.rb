cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7336"
  sha256 arm:   "4ab812d82009d36940a2eb44523542d8dfb55320c7f214481832ed24d2c4e4ff",
         intel: "2574d7a82168900adf17016f0a68656469a442f748d5717a07c1d619836e14cf"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
