cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5120"
  sha256 arm:   "b76295d5152ab4078e79c7057c0f6274fc635ebfe9b7e1e0cea95da508cbea11",
         intel: "f08c330184a72d53038455376cda9ea4f413e16e0a6dac5c56c774e0009d3cf5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
