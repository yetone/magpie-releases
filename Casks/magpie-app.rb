cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6167"
  sha256 arm:   "b4eb5ffc2fdc1728bd07c157e44fab755b2278df9e9d7e311376cb3726cb006d",
         intel: "48eabdf84615fe5b08c3a1306557cd79144107e32d6270c26676231091bc1b69"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
