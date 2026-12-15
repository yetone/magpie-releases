cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6575"
  sha256 arm:   "0d61542eccb8a57dd79c18f1b03ca86415c8d7609497d80780cbe9b800f90ac6",
         intel: "bad0e8db72ac33e011d1469af2070414ca05878b7602f997e5f05d20ec20066c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
