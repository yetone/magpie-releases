cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7741"
  sha256 arm:   "ff21162d35c34a36ca08a162194ad88fcd6677ab723452b72a9bcb9a66b0f8ec",
         intel: "554ff5fe2062539795d5db72b3574011f8d76851a755de53e38ec77551322a0e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
