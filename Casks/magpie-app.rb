cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6613"
  sha256 arm:   "dd9144db03e5a90cd3b2259033ab7089c59229b1ebaf462cf40454188e82db1c",
         intel: "3b3779018cfcb69244a1eab10894f8d9ee321c765926f3185c13a764b6695575"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
