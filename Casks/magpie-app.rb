cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5536"
  sha256 arm:   "678448c896ff0b30aee3ad43a73348bd086183574d777d1677f76c38f47e8e7a",
         intel: "88c5b431c76a483c0e4d5fe48ba439e6e580cbc3fbf0d5300178d13a55a0594e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
