cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6001"
  sha256 arm:   "d043d2cb3b62899efb250d63254abec4971bb2c79f99e11be09ec66d9161107f",
         intel: "f757de4ee54819a57a1af1695602c537386b33c8beaf326ff426fdff74dcacfa"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
