cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5196"
  sha256 arm:   "42e86b1d11c093ba52ff7ae607c9fe8a876369cc5c647b56beba879f5b628129",
         intel: "07904420a1d860eab17316f140341528aad9aceeb673685e3b9ca36d8f145737"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
