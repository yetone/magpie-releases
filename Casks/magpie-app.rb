cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7567"
  sha256 arm:   "6a7adca1e3e899c04ed47ad596e77d1055b365739990cc39e9f9f6f62eb79afe",
         intel: "100fa48dd7b57c96d88dc8e960d3856893da74511d4749e75a18127da27fd296"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
