cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6053"
  sha256 arm:   "0061ba57bc1a678d5bd6256b4be9200484d1f146b86786b1089381d0eed9adf6",
         intel: "d5fa65f1d5ff8d31c33c173eb6e19f1144a4de5bc78637ea2873c3deeb074979"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
