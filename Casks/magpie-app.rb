cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5559"
  sha256 arm:   "fbff05652460f1836dbbc665c84b07d245c39c36a4ef844834584fb442dca69e",
         intel: "42f94b7344a8f9ee9ea574c15c433af7b755dc6fea0a0785e39704c4bcd2b001"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
