cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6311"
  sha256 arm:   "4b30f2e43ffdfb53b4bedb3ba2c2f4f3b33a9b85816f8439b5ffe79acae3ad04",
         intel: "fcdecb32c28c4d854d2a458f4cd5daebafc293a1955ebaa35c16f0d3cae0effa"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
