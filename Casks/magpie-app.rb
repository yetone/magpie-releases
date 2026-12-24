cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7388"
  sha256 arm:   "894f2cbed4f26b9af9bc5f2cd647481b88bf3bb481c71e159bfc2d5f8f948550",
         intel: "e84a75bf7e6f13d1f626a66df8b16d09028dd8ad8e089cac6fa7d3c09d6931a2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
