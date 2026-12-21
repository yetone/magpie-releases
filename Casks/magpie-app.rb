cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7010"
  sha256 arm:   "223f6e1b2b9930273f855e16be1996c9b3dacb24afb95f7794434c060d7ca571",
         intel: "bf9e71f52c63ac14e6f9a7f9ef00dc29d5864812eccd2e4141f999e68ed05076"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
