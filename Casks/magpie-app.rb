cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7257"
  sha256 arm:   "9b0d97499253911c05aa071274f27973216579b7b98c69ade8170021e48a71b0",
         intel: "1cf5b35d6f07e1e4503c246a4bf8c44d87aeff1039e6bcf9bec02fa99f44972a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
