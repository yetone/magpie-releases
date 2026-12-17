cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6649"
  sha256 arm:   "3809a4fa89b2a7dfbf1bd3c3a32a22fd82c20e1a69df1da314366950a5fb1aff",
         intel: "26f2266cb2d37b7c168de0afba53fadc85c3516654cc7473bdb1f16e8579306b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
