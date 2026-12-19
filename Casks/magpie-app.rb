cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6767"
  sha256 arm:   "f3f696843148dab020999f20e807c7f7cc51d69e9d712b435117808d379896a0",
         intel: "565ef62afa38a1efc20844aa163bd341eb687c2834b1543fb0639657003984e0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
