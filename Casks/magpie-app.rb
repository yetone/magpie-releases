cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5655"
  sha256 arm:   "9cfa1a61fff5cc9b8a30d3424835bab4429111822ca11653ca99d79c0ead1240",
         intel: "f39bc3eb524487b5424e6efc07ef9da6cab08ae69daaa91fa838268c4f55db40"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
