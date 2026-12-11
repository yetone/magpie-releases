cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6172"
  sha256 arm:   "6d31c43a5d26468c62053e6369ec46a4e63c716f60d08dbcadb72e4bf1095645",
         intel: "40ef8061a9335d44bc32006a4885f9548e047cc499ed53c44b0fee49370c3f82"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
