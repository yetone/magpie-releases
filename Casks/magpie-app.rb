cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8086"
  sha256 arm:   "643ee02c9a4312368f8457e4671e47ed47967214a83a385dbf2b181470780e16",
         intel: "683a7aba8209c4c15ace0981998f1dc0b9a54e064a43ecad29c171b5a628a860"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
