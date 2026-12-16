cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6611"
  sha256 arm:   "3bbef89475a59ae1c0c1508fd26452d7ba5aadcfa069ba97887babfece4483d4",
         intel: "ebfdf03f625750777d607d7416a61768a3aa3f1ec040ecb102b54a7ed8d39d0b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
