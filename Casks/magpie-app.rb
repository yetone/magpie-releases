cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7023"
  sha256 arm:   "886bf9b1bc6a8d98a0b72451dcba372ec7f7405a6c71bd782995dac301b08943",
         intel: "6337e45a58a561945dd79861772c1eed00b91fb828e464de2eb5bee2a974d99b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
