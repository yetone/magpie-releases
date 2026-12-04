cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5600"
  sha256 arm:   "041155e9fca91d96708d1c6ad46fcaa771e653d384e503eab250f22a03a52bfe",
         intel: "e03fe3a5692636681921aed2b49f8790ae1397689207d036dee9031964cd6018"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
