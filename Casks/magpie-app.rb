cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5982"
  sha256 arm:   "92c27e2e3b0fc581f214fe2ef3b004b7a6874e08bf64ee2dd78167753d84b425",
         intel: "51e7bc69913e06addc0bc81ddcec6b082b452f508590a48862eb15babefeb3f2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
