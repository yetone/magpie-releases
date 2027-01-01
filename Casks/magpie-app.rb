cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8180"
  sha256 arm:   "6a1b62837db1eba659fcaaf87770d177a0466b2b992fbeb9c88adc668322b099",
         intel: "28dfcd83dc3d12be8ef1684833880346d37b3fa81f91067ba2db4acd06ea9c73"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
