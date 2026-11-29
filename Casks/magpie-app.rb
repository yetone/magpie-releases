cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5103"
  sha256 arm:   "c67293abc114122751c821dc994e600fb47624f08a0070275693d1f725f88ae0",
         intel: "58df98c3ea6386c60684ab04d4c51ffb2be6c9f3e1a4e9b1f716086328daf62b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
