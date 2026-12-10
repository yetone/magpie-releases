cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6152"
  sha256 arm:   "5fe9a434e21258734221252d2184c47687725c797063923ef496e6d79ff28255",
         intel: "4341f9e6fa02268106f3787493f83da29a38fc1f984b875756376c6bb1d3ffed"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
