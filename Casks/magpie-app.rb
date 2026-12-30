cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8067"
  sha256 arm:   "a257e32c5289963eeb8e3469d1c0657601a453c1bded6ef3c6388767272db003",
         intel: "e9dadcc833a0e7b761d49ab1b4bea6d65588187a3273b2a21f1ba8157e2d751b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
