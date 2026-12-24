cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7482"
  sha256 arm:   "85b0e5c91625244a0aab5761b8e6667b018ae8625ba87fd3c9a89b6f8c2c73bd",
         intel: "c9d1956ef23683d427c8e452aaddbf3a2828baf669e7d3a2b7f0feb0dcb8da00"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
