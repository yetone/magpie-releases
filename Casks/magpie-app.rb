cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5549"
  sha256 arm:   "4c1e9702b9078f9022e412f5ae7b306c906f28191d5e0ecfdd6af87c98e01788",
         intel: "398c83bab1c070f8e6ce972d17ee80e0f852b525fbace5d279e505cf09d5eb40"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
