cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6142"
  sha256 arm:   "509d60914fe558e2c496fdaa6c5103e02376bb601ccbc08e40fac7a9e8ee4020",
         intel: "bd2ce859408ed34ecdf54aee0c39bde6676fc2d83e6a1a5e02336be245c7e5e3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
