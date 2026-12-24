cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7377"
  sha256 arm:   "b5f9de559b4f7d3a985bf539a8dd1201ecd7d318a06350f39662bfdac3841807",
         intel: "4c49c79c3465614500644530e3f9f1baf1ba8e6a0e97b5fea26f16ed82231ba4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
