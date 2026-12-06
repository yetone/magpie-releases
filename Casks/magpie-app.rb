cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5834"
  sha256 arm:   "8e48f9998b1344e791af643c2eb98e3435b115624c58cff2d0910abb498be2d4",
         intel: "6aae8b221dddf72be215904323d635f9cafbfd24eaf7e3968ccecb42bc9b1955"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
