cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6503"
  sha256 arm:   "f594b4e5327e7116abed177d528325344656c4abd15b052c7a894a11d0be6f8d",
         intel: "c3a395fc2bcf17cd5a44e014ceb16dc9364100714479b68023d7a0063691449b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
