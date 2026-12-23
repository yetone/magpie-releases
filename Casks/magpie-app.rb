cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7277"
  sha256 arm:   "64769ca4f317c99ecca021d1cebfc24a8cc18bbb9e857464a2a3e2ac332b14d7",
         intel: "f55039c03e87353e1f01a711065daedcdcd66238e89713d3c4479ca5bee84ee2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
