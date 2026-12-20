cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6929"
  sha256 arm:   "25544b67da7079149e6d454efdc8da33b5660a0f0f2a8ab83b2c4dba4735fdc0",
         intel: "3657c93550514bf32807924f52dfbc7e6fe0ae3ece41b727b356232c9f135db6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
