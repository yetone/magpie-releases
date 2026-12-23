cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7236"
  sha256 arm:   "5f928ce1d78666f813c76553df2e430cef4f138338e2144bea554f5ed4470cea",
         intel: "7baf72d79af395d10fbf2260a017fb36213e869e8f89561f79d3c255693b3c94"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
