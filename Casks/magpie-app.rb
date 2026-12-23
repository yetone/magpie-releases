cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7306"
  sha256 arm:   "e63ba5095df0434db91a12c010c435a6158f172dc7b3ccd4bc57409985d32e1a",
         intel: "d1187a6395168ac58bb2dc01708488b8f132d044ac402d4009340a5f576840d4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
