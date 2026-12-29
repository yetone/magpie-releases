cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7946"
  sha256 arm:   "0c75e9994738512a063e90fd4d380aca43d39654e159175ec284c0dcd5e6b484",
         intel: "303854946b4fff8a526aefe50a13f2c438c5dab8133253de2c9e7fd8f4900225"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
