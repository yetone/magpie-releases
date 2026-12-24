cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7374"
  sha256 arm:   "bbb894110b1819cd9a6aae501c0cd83d56f0b9d4b15f4f13c3f736131c0e49ea",
         intel: "1344d3e8412860b13220983888cfd44c91a01f5464dff3e21f887260d13c03f4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
