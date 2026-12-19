cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6829"
  sha256 arm:   "134e0e18e240a5f9e9e412450d270d646eb13ae86e9b7eef0254b9723060f7f9",
         intel: "a5136327aea4f268ea59ec9079cbb79c942ee7c9328688a64ad979a4749af347"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
