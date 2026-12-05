cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5747"
  sha256 arm:   "c9552f51fa934724d27dc682eaef5d681f75cd97cbf5fef967e81a1c01c923a9",
         intel: "6c5402ef11d81b860c06ebc671f6e480edb9e32c347f8c20fcf7f810354b1fe2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
