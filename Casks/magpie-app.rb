cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7429"
  sha256 arm:   "30ccbfb2f759cf87da4d424564b8857ef495124ea3902e01fb9b136bfe054538",
         intel: "7459e75d5c52ff22257646b6f3a2f2043a572fbd6c374a3e4f45b405dfdd4152"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
