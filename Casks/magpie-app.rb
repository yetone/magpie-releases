cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5343"
  sha256 arm:   "91ab5cfd49febf8bdf328ad5502a597999f85854f4526679b328f9d7541bd0aa",
         intel: "29367579230fd9867348e091ed38eb431d76502019cd0db627bc6f590c644ba7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
