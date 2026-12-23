cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7161"
  sha256 arm:   "9fcf10610a2fb0ea1711d1cbb44a97190b6f976d5c126f681725b9251cd52b53",
         intel: "9f964d3b9a40cf5a04093aaa64f20e356a9dc5cbd69d5d87c0b73eff63b42697"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
