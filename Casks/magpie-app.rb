cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6906"
  sha256 arm:   "5eb35f779edf64a9b96e9c28ab3be35c804aa2ac4ae8b46c7fa87a1c57db932a",
         intel: "fa22354019e74d755ca81b0b6c5b78854857777a2b5d1a5f921287da7dfdb132"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
