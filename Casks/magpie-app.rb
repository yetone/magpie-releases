cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7932"
  sha256 arm:   "6d67f71256abdf7f0ed16993e52efc0bc5ddae18f6c7795e25a564c84e3ef2b0",
         intel: "d80329028435f9fedbf427b62c86b3b16fd55050a6624212a401b6c4fb1de046"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
