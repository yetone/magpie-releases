cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5132"
  sha256 arm:   "e9c7962c80cf0f5f9ecf5d6dad0870da983a29fa4746e0b2aa94ea9b9055ba03",
         intel: "7c15ea41349169588152cefdd8f223c52f46f81f8b7fb527ab25d111e3fcad32"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
