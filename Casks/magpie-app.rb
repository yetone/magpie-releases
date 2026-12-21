cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7041"
  sha256 arm:   "789460d73c3920ff3525802dc9532ec3a45a48b9937a619f659740c8e95dd71b",
         intel: "9e3e555111fe6499fdaaceda16533763f47509b20a86d8a1e0257875625b7bdd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
