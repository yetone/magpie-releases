cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7849"
  sha256 arm:   "18c3473da8d2b4af353c80fcaf301ae702c5e20c2b1b13eb03c3e5123c6ad17b",
         intel: "195b647d490d36d12b856e20c3ac51dfdf6d1c70bb1dcdcc208c49df8d994e12"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
