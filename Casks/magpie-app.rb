cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6578"
  sha256 arm:   "890c6209b5f34a118a191421881afc950dff6c0dc19fde2d593e2b163a6c3772",
         intel: "2dff67efda11c6e668b3569cb468fbd8911a6a9e277beba4a08fb82a495e6f3c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
