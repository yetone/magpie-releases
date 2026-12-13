cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6368"
  sha256 arm:   "6232d8ad9242249118dd201a7feca4cc8f1c3b1e3a897352ffefcf85d358d6c9",
         intel: "f8fbab759988a03f03414fe67c36c7745c66df0d41fddaf857b2479dbbe8500d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
