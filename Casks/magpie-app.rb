cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6888"
  sha256 arm:   "bcccdff1a1512ea672628a164efbff246c41aa39786f877a3026a3feba71de39",
         intel: "22e29ce5eb13524e61cf261a64722a15fe7418e925644a0c5230446f7307ecff"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
