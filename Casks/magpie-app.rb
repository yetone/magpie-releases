cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7974"
  sha256 arm:   "a3faba215ee9216e9ffeff26fcfb301b4614af9cb0d9274eae53afc85d529552",
         intel: "4296fc20ff4fe9dfc00b8cac04d577a6e21dbf4bc8345b3f4be26db7acf07727"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
