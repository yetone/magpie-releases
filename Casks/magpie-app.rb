cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6968"
  sha256 arm:   "3443900adc46ca6dcca3a9787255b98e0c5733c9a58ce05bc1cb778d8da8bfd4",
         intel: "8d756e43a1d94d4527b2d2d895862cc107988c12ecbe58f1fc6eecee1add273e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
