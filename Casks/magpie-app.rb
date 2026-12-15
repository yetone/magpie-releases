cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6558"
  sha256 arm:   "d597ae3e6eedb8bebd02071d1146706681f8f33f7c0dfe171a5b7f7096e5fedf",
         intel: "feb6f83c77ce7f92d3a34d7a0423c9d4deff96f5f6facce74675c90eaabb0fe4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
