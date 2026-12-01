cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5283"
  sha256 arm:   "d7cab3265cdfe9c2a3b602b7c242f0eceb8b77741ea14c8414a51406e4c05b0b",
         intel: "f1ab4108c31f4d63c85d4528ec7e6331af8045abbf0734f9227707272b8f9184"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
