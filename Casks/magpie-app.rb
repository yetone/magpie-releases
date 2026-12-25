cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7565"
  sha256 arm:   "01c56777a1c36d9a0a36332aaee1c7da2b54f90325f25486581b5e8903c98d2e",
         intel: "be36d3244bf9e82c92207f855ab32bb99f79ad2852c0f0cad015478b2c1aa6c5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
