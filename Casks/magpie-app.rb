cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5652"
  sha256 arm:   "0207bdd434244e3752e2501bb4175d713f17907a1baa3b7bc9b0d8ca739a7f23",
         intel: "091a7450667c64c79fba071f069920072af6a5f1c3c220601b89654088d0adeb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
