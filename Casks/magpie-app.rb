cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5418"
  sha256 arm:   "995efbc26b5a5cca3f6efc144ccab5037f42c8fe59a9aa16c871c3e6d916f0df",
         intel: "3c7f6259e6e75c2191df65fce6986cdad9c73e92b0844feaeb6b1130be3eff68"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
