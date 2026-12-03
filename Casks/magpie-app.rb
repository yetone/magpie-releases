cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5506"
  sha256 arm:   "d7c5761373eda523256db4802814f72b42c4625648e369f7a5be96d9948caade",
         intel: "127ef99a3d48a25200f4c02c876fd9096a9b6937d75ea01020aa8d265ff18226"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
