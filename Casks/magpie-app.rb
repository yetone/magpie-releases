cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5706"
  sha256 arm:   "f752d12481ac3d303efe7931b02c237cceb83ffaf1aa4c855313025798d56f0b",
         intel: "3979ecea99c4c9e7a8ef1561eb6e913fa9d3120f9cf6834fb34531ce385971d9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
