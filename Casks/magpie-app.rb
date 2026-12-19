cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6835"
  sha256 arm:   "bf97ff8afa4867abc4c5b56cfac5f1970f3eaba4d435d8c95e461aefdcd54d53",
         intel: "2da8d0ddc72584dd4549bbcc5b0868a5f77e77b413097539ab102ba37ade9890"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
