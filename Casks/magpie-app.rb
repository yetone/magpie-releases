cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6482"
  sha256 arm:   "9cae406a84190aaee54a12d5de38fa1767116e305853355436cb175c5e2483b4",
         intel: "fa24dace8718dab55b750fc0817ea6151df8de81556b129edafce99ce1addb2a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
