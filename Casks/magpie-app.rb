cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5528"
  sha256 arm:   "28f9eb18e2018cb91c12ab155f70118d27e0f41de188e1fa3a6b85f4f9ec4baf",
         intel: "bfcde47ec6a0319999089bfb94f0fa69bc7f3a25ae87b5c51e590fdfdfa96124"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
