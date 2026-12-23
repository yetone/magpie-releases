cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7295"
  sha256 arm:   "2eb31aa74f5ef1dbd51948e163fab172d14ef8ea8aaf782625fc5b953534947a",
         intel: "45ae1f91aef7e93321209412a6c5a4b376b2ca853e7ff3ff8787b94ec02bc828"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
