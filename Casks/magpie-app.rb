cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6643"
  sha256 arm:   "25aeb23818b4f8395ba03c7a02a90482f71655ae3f514670ab8f268c99c20e2b",
         intel: "9eccf366bffd51f5b651e14c1ca0634ecb943919905ba254227b52cfd4c187a5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
