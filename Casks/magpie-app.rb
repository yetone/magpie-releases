cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6765"
  sha256 arm:   "4161703b0986602278679c183414b794be2c73b903346b51aef993b190062147",
         intel: "c1bee9de89d6778d2670e7b19f439af5c875588f72872d4d9d41414f37860c0c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
