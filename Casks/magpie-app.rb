cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5542"
  sha256 arm:   "7b5cc0de804bd4d9c8a2ef88886cae8696284b60e640627339dac3f9a280aac2",
         intel: "a673f28be194aab06e8001b668baa272048f54210b239ec5c6c4ab1b840d5cc1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
