cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8218"
  sha256 arm:   "3fb0ce11956c104f225183ae4e17a8d16eda72cf92b2084d71045f5062a2877a",
         intel: "b729dbfbf475c104ca39e836ec3f8ac6184adee843e671077c76a5254f6a019d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
