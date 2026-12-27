cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7857"
  sha256 arm:   "061ac42091aa283ff52e4ed33ce2e30d3f10fb55ce36226379668813e3958101",
         intel: "50bc440e6ba990e45952143cf03ec9b3e32de29720e9f9aa3dfba901d819a804"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
