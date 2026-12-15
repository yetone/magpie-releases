cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6565"
  sha256 arm:   "e68fdbe0b618ca3070cbe856f3337c72815977790c0d6f24e6f381d93ecb89e4",
         intel: "d6cdee5e76b5d516c7e443056b15fc21992c5f6e44f20ec8447fbfbcb07fad1f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
