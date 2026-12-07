cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5881"
  sha256 arm:   "5b79626df512cf368b20cdad35bb4ceb0316611c26a300b539e68337171f6604",
         intel: "f9013836b1ecb593136aad2c884be79d11a5b862a159633b7aab56122fe9934a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
