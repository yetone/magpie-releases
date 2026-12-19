cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6833"
  sha256 arm:   "468cf2461410b6865e30110de13b9921002e1b305a110b948042ba450ec93669",
         intel: "9e788850363a53e36451c6be31ab88bd0b8ccf1e523de79d0e0c54b61cca0346"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
