cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6883"
  sha256 arm:   "f5e31a8593d2d00b5747506b0b35afa4b187c3c29ab9bee8118eac628790e30c",
         intel: "08842b84dffcba2fbbabb60c2db822385e132dea137eeaaf1103c44deb16b744"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
