cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6959"
  sha256 arm:   "15676e211a4a4cbbbf3f474ce8e0579a01b4a3b0b251012558f900d41f2b5a08",
         intel: "3688b89cf8a4f67a9eed265797d0217e3e2b6a57a27800cb33d6098004562f92"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
