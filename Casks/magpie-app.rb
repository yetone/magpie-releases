cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7094"
  sha256 arm:   "86ca13a6c31d424ec6b3005f1a0ac2aed9b4262f185d59f39208d16013ab5134",
         intel: "06ea852f1378230e5200c107597723d46ef4b13796b029f6226e55c0ce83be86"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
