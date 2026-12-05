cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5741"
  sha256 arm:   "a9a0edeb3c1fc13bc719a54a75d1d04eeb50703fb28b536bc969f977cae2cdd2",
         intel: "5800a29d0ab7850ea511183b94f568abc4cf60365d991b97ae44baac542db96c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
