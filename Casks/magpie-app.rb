cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6136"
  sha256 arm:   "b38fe1f0b89fbb049360dc992b114d1c7d493095d57bcf5010087f7fc0c3644e",
         intel: "3056046cefccd72c14c6c6dcb727a0b9e4ddf4e7f98a1a0bea2cc25c02473d5f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
