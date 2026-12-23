cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7245"
  sha256 arm:   "6d19f465ce60dad8e75c35aed6e28fcca36cef6d35fc86a71aa9689346561bea",
         intel: "225fee5b705ebba8d7ccc5433bb9a7bd6e37a290e8734d05dc4b7e0764a89915"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
