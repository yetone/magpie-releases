cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7806"
  sha256 arm:   "98be94036b51dfdb01b91e7fad0d46d5bb87e5e06f3a4e12d2f464468f05a6d2",
         intel: "4444d0c387a7fc3242e9e14398fe51bffb1d6e8fc5f506c8f5c92d32af46bec2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
