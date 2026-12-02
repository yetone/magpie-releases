cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5359"
  sha256 arm:   "d8bbfa7fddb1a0e3355034c712f90813a448154cf59fed925342aa61424e46af",
         intel: "a95604448352b13e264b33dd8d26ba7f73ba6657f857f7703d13e9ff0d2a50e0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
