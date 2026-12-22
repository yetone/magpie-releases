cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7103"
  sha256 arm:   "4bcac17e391d8f3a02fe633468f32757751a982d450e07aebcf89f37bea3c84f",
         intel: "9920f9d09398a600cd4c727fbf96e1483bcb2ef0df6118ab1e49aee3e5c1143c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
