cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6678"
  sha256 arm:   "a4153b0cc9c7fe2d5e535e84a066a37020f5a87f42242a2e409d1cf2cb8b8c53",
         intel: "da1c7d9ecf27f500aa263cd2971268ab0bf961686fee56531f6f89673ff77750"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
