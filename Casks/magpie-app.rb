cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6932"
  sha256 arm:   "dcef3021a5b9fba5033b48addcf1166e3e6766045df54bc8d0d8b6715d3080eb",
         intel: "0da20edd8bed2dd8dc826e877b1513784ae4345c9670e3a99a940753939f7de0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
