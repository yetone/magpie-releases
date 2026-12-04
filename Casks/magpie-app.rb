cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5567"
  sha256 arm:   "15e73feb4bd54924817b5c8372077a4b922d52f73ccf78fc97a82a10ff6bde81",
         intel: "e8a25f8ec0437b23c0298ed5745f20ca3a2e26c5ac0ed024410b7045d70f5f12"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
