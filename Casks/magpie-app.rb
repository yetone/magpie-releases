cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8018"
  sha256 arm:   "10f6376e349409978edefb77d74e950ef3f48e037906c7af7bc15ed1340d3f23",
         intel: "6bf66e0a578a7ea94e25272b078a55533f607d230a3b3561c04f50a0c1fc1398"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
