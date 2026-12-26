cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7723"
  sha256 arm:   "ba5be95292c4e9b8ed08a62fb57db4beb7be342537682c30acaf5ed1db90a9fe",
         intel: "6f41a56b713a7f556e766e8d849d0940de926b0e7e504a8f74e2f10d2b550fc7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
