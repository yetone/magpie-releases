cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6294"
  sha256 arm:   "1e4cde9ca247f72a3a4697d53e6155fa2f702064793f6e7e5c879237a52a5d41",
         intel: "25ddaaf2cbd07b3943c49d3a42dd54514dc92ce8b7f829655c6749095fbc7c7c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
