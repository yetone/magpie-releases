cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5426"
  sha256 arm:   "7bba1f17890903318bc3306b86f1d15d7f4a7e72d6efdd68b8633c722f36ce30",
         intel: "de03e4443b0cda86b5c061ecb1bc90c5fb752530bece9e43857e6878e8ed4015"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
