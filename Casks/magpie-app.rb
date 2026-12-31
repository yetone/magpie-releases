cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8099"
  sha256 arm:   "d2ea7a8c8532cf53846c9abacaa373b648dd1f9b8ad24e6b49502c3952e42f06",
         intel: "8ce1f8a061fcbdafd97e984d14cc102923e60fb3ca4e42cc63daf09a60f518d9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
