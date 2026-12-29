cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7980"
  sha256 arm:   "6c41aac43ced1bf76388ed508c977f802c83ee910faf245cdfbfa9463430ad98",
         intel: "466cf46997e3ebd67f0908e12f61f4977aa63ab4349807bec687b3fb8e9ea2b4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
