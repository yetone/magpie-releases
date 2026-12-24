cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7333"
  sha256 arm:   "95b4b7bd66ee208dd20c558031f9da6eb14cef7d0924977dd71b33c2ce6e7b04",
         intel: "7371947400d6019e20b5d31de1bf82b82378a09743b9190774a91762b39ef4e2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
