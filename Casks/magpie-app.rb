cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7583"
  sha256 arm:   "a66384dc286aeffd929e103a67581bf9e4060bd08051c2e525acaafc4d258054",
         intel: "c961d928f86fdcbb9968fdb040563d828c9a8fd87aae8892f486a6097be59585"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
