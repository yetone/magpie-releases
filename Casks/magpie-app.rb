cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5554"
  sha256 arm:   "bf49bc039df02b07c5187ab154c5fa359fe29d98c0746a6324b117068a667858",
         intel: "a0895e9c2f46df2c7a38982b2d0fd51fb74dabd0954590ec282c6b251224b669"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
