cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5307"
  sha256 arm:   "9820985e1f1d372bd1b2f274b59d9cc75b3453c23cd0b126e7bdca6380babe36",
         intel: "a86bbff92cabece43218e46307582583bf136676d55699798ac060ecc639d00c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
