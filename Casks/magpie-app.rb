cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8236"
  sha256 arm:   "181b01108f029c5960b68f9325a4dde6c027efd7e58e5d76fe1327462299d4c1",
         intel: "f42d066c6faa034b3a4652085295b985e4e29c864e8645855424f621d819df64"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
