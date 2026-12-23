cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7282"
  sha256 arm:   "fbde685c15a3c0096206fd656cc6ed55449cc4a02b66960e1bf6636ee502e3d0",
         intel: "57840895eae0ac99e1749cdca322b18b09520ddf32f5b3507ebc28ff30238022"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
