cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8113"
  sha256 arm:   "695bfd4c9257c119a25e2fe8d83ea049c4b43ba6b55580fde188552f1e4e6314",
         intel: "496d8f7f4f712d5619d01289d210c9f2e2098f48d8f99ace58751a58bd411c2b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
