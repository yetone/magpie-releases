cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6402"
  sha256 arm:   "68b6fa942972b2f86d945efab1f28e6fedbe3bd87e91f89c1e0be3a031197740",
         intel: "360b4a5d293cece71b4da77bcd3dd9f545159d53b373c7cb586578142d819de6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
