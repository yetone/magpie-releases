cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7081"
  sha256 arm:   "57b598ef6303d75d9adc03f4c6a3d5ba3c7dce0377dab090a6fc7cce11744961",
         intel: "4c6d15130088340ffdcd21b73b2a367e13a906b93d8d4617536be95f6a60a696"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
