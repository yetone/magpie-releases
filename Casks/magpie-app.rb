cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6881"
  sha256 arm:   "50956968600cd26e443fdccffcd954f6b096b7b85c1d07e122933ead89153653",
         intel: "f452c59a504f5fc692767e54cc2d2ccab70861bc7aabcc2aee07dd5079888880"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
