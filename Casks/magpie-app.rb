cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7363"
  sha256 arm:   "868b98964c68489067193acbe8abbaf2ac6f79f74d5cdeae4115020d735cd287",
         intel: "e5400b48166e09829965e6a1f8f38c00bc4b69b044b85baa8181d375f5877410"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
