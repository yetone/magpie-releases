cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7828"
  sha256 arm:   "e6b1c0ade49a10ae80456c7409bacbd604d41d1087aff5bc67fd9d090dfeb11f",
         intel: "f3f41eb99fe6c1574a9dc5291bccb3fbc9e4ca36fc23a595624421e1cc613cbf"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
