cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6326"
  sha256 arm:   "e12982ecff808e7ea6b8093032d68ebda2aa532543dea4572af56ce0b482ef94",
         intel: "148857dad2baee01b72fbe7d56f5b7ba60c7b11bdef89ab7266ba0d97d255c1d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
