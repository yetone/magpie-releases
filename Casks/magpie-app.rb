cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6090"
  sha256 arm:   "ec4af3cc2d70a2174481007f66321f7dc12d3e13a04ae93709c5c94f3b739211",
         intel: "4a1cf74a61e1f8029cbeaa845d52f753b8cb2308518b77cb9850cec33861cc0b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
