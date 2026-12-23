cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7241"
  sha256 arm:   "c2a1835230c4589c015ba448a52352520d2077b86bc64b9f0a95c000ab9e81ee",
         intel: "6644e4c39c8071387df06cb494ad484fde1d027db247fcf64f96135476a8cd47"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
