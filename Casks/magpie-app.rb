cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5782"
  sha256 arm:   "6783fd73ce3552645561a80e1bd51cbcc7073f31be5249a2e1cc2eb8099ec401",
         intel: "f292c0fa9cccf4cf6062098769417f8ed8fa5fb7266654c25a14905b2278379e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
