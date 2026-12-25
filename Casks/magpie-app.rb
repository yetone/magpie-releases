cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7648"
  sha256 arm:   "22cdadf83a7e7049a93e7c2493aefa3004acd50a72587e75887839a9ffd0563d",
         intel: "ec90bf592a73a0e2f6469628ef6ba6e709c43e6ad65d5a9978dd44a04c742b9d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
