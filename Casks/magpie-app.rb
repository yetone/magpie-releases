cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6046"
  sha256 arm:   "38b35051d4474db2f22f62e693e510387626be0e07dba0da57d995747bf5b08e",
         intel: "e19e7e6af4aecbb03a14df180812724e409adac97a1b684c63af1d2e5c6b55da"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
