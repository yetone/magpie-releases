cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6618"
  sha256 arm:   "10216fcc7c9606e3a5b40f7c7cb95828f2793c9009c3ee3d00a225c71659c8b4",
         intel: "f459ef0b0aa9eb07d9ecd96a09665ed3dde33100fcd0e0395d2402fcbb99ed56"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
