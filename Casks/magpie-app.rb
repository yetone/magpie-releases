cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7175"
  sha256 arm:   "20a3b7fc42dca5452ee91c378048c25d0c251fbd1845ac7b642f834df876fa1b",
         intel: "c1ff6e9086c0ef2ab6ddf5b741bcacc7fb958dee8ef67a9093c9817adca79f54"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
