cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5177"
  sha256 arm:   "6beac48893a8113c2685dcc44ee44a7126fc39ef6b0b7a089db9524a63953440",
         intel: "ed314691b3b1fbe2fd728f42eaa6659d1e9586699a16daa77c60c5b33ea410fa"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
