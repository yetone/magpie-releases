cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8175"
  sha256 arm:   "6305ca6f03f8341cacbf031558ba6cb4ae0702d515b2655a51dbf5e0f7b0abb0",
         intel: "947c4ccc2e9c655e0402e8b700b428c46c175d713269a8805257d3ab7ad4a2e5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
