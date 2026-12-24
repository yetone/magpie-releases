cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7418"
  sha256 arm:   "6863d37937357751c327e2ac222b14e69ded2f82dfdce7ee94e9225a866629ec",
         intel: "d3eebef491241ba6a1854f31df93979f08ecb24b25415f009c708a9e5ee94419"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
