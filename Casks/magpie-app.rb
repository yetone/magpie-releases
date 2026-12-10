cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6146"
  sha256 arm:   "50724857fcfa718bf3aee18c1c25346f4f57ee96275e3b4e2428594deb039025",
         intel: "5fd8c371418ed891c75a657f02f871ed6bae444ba645cde29c9736673e2fb332"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
