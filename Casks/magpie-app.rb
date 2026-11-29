cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5133"
  sha256 arm:   "95351e3c6403301b20d5180fe7c5aa3696c65bc47e3e4fd81d78c7458acc46c2",
         intel: "be64d731b15a73bc52897e1ff115d2baf52c0abaace8a8c2aabe25f264e52f8f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
