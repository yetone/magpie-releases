cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6187"
  sha256 arm:   "b8c2c96fe4405f580ad5e09f530b62be7d0f9ccc72717fe5d68ff2e97ec5d32c",
         intel: "61c28ad8c2873270265d191065370f104647e150c771bbfb09771aa369755713"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
