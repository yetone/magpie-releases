cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7142"
  sha256 arm:   "f919c990ac191e3eb0c3fce493522e97c999782801e999f30f1afdba8487869f",
         intel: "db686fe5dffd1e0c7862297350a37113d7037c181486f58d2730171f4a7d1e80"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
