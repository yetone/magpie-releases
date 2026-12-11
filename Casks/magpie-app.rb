cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6182"
  sha256 arm:   "74eec68ebc833bd48b1227428cd7f3c24e59ab01fa2170e1667984ff74bbc485",
         intel: "f443baf383f811fc3bc81cd9c2fd029d6b6b0ae4dcd9237c3c0250a4e4eee3eb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
