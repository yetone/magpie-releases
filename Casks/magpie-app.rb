cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5971"
  sha256 arm:   "5e0c00742d0c14ba69f6d2f40c24e515b0cb272cc18c593f8f38a7964093a33e",
         intel: "d4a51fbdddcfe57274a857ad0d459f48950fcd0023aaa8c81b5bfd2638474e65"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
