cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8079"
  sha256 arm:   "3951e1ffbe20403f9e1f387bab70cfc897b605503a284fe68e00b88d89e6a2cb",
         intel: "4a17018df85410281be9addc3a6c0c39ff943ba64dd57a0ed2e6d4cd33378064"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
