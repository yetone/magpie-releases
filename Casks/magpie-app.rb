cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6127"
  sha256 arm:   "c8f0a28390e307a40caf33d79f78ce942939c10d1d0272aec1e70b7e1bd28f67",
         intel: "7913205ddc5c870b0d633281129743113c65392dd78064d80d3bf63bace7a6f7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
