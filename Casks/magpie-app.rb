cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5248"
  sha256 arm:   "a4e04adb87578f8017c09c514b3b4ac30ec65f69c31506c8e9eba5ebd8240621",
         intel: "600ead56c139ff3e4203464f3fa4edb36b57313e2a27e4e8d3f5b5d5dbb8cb57"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
