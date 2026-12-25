cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7593"
  sha256 arm:   "b30a9c024ffc8765b2b9c8b5542d79ae65c402c4041ebfacc7be5a050741998e",
         intel: "6adc985c01881b7bd11ffba2aa04cb61df22b841c711cd000f5ebcc9ff246bec"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
