cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7247"
  sha256 arm:   "f4c6958b6342b7cf4116116462525f90e6601f6b16fb6b3eebc3bc6171294be2",
         intel: "430d904abf47f37e5e8e56ca4c1da063fe151d348c75c5eb0d7967579ab01c78"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
