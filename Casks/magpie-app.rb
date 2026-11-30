cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5143"
  sha256 arm:   "8d52e6fb1a8ee4830c06fa27e99c42f422bec196a58dd8fc054e5ab870786f44",
         intel: "949e93be048029e9f88114bb3f224cab7c67c00f1ba903cc150beea7a62b9250"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
