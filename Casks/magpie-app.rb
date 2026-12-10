cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6144"
  sha256 arm:   "20005c9235c48984012eefce1e85b0cbcd3fbb9b40aab42694dfdf9c136b191f",
         intel: "16d499f7ee13301e8f9976916caee1da96ca960ae40c9c2b46752e9e26675fd1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
