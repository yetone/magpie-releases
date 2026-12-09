cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6003"
  sha256 arm:   "dbf6ff67fe50a39b253bbcc70ec775497fe63fcdf578169a88574c5d8d1fa04a",
         intel: "c312b14fa8f6e2f5bf386fd3c0a00462b0ece1c6f8aae6f0958cffcf5859feae"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
