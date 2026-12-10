cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6108"
  sha256 arm:   "2651257c250bec1c7e25da501933a0f66a7405ce3e66e18ee90ff357fc7bbd20",
         intel: "53702072446962f34f17f7718921d8e4847dcd0c88417c37f9371f067bda0881"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
