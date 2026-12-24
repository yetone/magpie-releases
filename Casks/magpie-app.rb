cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7436"
  sha256 arm:   "105f81c49cb7d3f7841a3b352f5c5dc433d9607ea826c03449cc3198af0fd813",
         intel: "5c182cfbf075dfdbd231b35f5f6a1393638f19ed950af09d5350946f6510fb0d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
