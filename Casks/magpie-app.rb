cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7825"
  sha256 arm:   "84e679c9cf1a4fb1a161bffa1a4541eeaa273a3c784460a1da45b3a9192ca1e3",
         intel: "0514c874e0d9cdb4a53cfe54b04fb9f7587936379cc334b8ef6c264948dbcb3d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
