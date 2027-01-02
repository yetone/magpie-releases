cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8248"
  sha256 arm:   "dba39d0adad2e9582281a346e955d128bb9fb8684c89a6ce3163fb553b9e6277",
         intel: "b101328b64cb0df5630edcecf50c159ce869ec3c257a07528d16a561dbab6221"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
