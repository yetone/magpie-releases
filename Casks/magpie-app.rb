cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7491"
  sha256 arm:   "6916e2ddc6be3a441e4d4a9f75721e6676d6384a5ff34373a5c3ea920915a123",
         intel: "b1767abbc7b5aad989619af941a9e8a6fcb7804d95c6163e195037c69eaf9eff"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
