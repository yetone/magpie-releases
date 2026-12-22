cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7114"
  sha256 arm:   "54f5033304231153b0776c29a8a37bc86d4d19cb55c248a6cb2f343ed7a2ad2a",
         intel: "13dacf61992f5f148b1222b49baf4e8beaec33b365023d0e0855882a69512751"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
