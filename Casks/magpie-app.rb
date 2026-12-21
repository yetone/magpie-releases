cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7000"
  sha256 arm:   "97245b854e77385d24c6b5b7e672485dfc03079df2f72e47e08b798d5c703f39",
         intel: "fa1fe733565eb9bb2e5ff43637d2dc1c291390f13c3631f72859659f1f0e2444"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
