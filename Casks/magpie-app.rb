cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7958"
  sha256 arm:   "cf4235ad8f19a28b1035edc48a0141f6f0c1a7074b098a30ae3294a515e65e90",
         intel: "1583d91d083d4bf0d3b2997f075dd0aedc5fa94ffa1592d3c57cec5b299ab301"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
