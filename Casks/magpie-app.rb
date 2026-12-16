cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6632"
  sha256 arm:   "9a83ab7ed30d82b7739e4d6e72dca9829383eddec0e99426bccacfb4713f52d1",
         intel: "6d344a445364077543430f0850bfab548269834c9fe8faab1ccf6f46038bc462"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
