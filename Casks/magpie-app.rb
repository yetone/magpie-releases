cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6395"
  sha256 arm:   "5d9b26f029b790e8b16015ecfecd1790aa4a37bf832e031d8ecfb1bbaa7edc7e",
         intel: "f4e77edbdc955e5e51a981d8098df08270eb4072ea02fbb978b08ea528e3dbda"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
