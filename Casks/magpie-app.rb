cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7403"
  sha256 arm:   "dd331f30cb14480ededee15940673ba61345d6a82dcd760ce7f3450ecce590ab",
         intel: "a21ef7d4993f65845de8af04974ebc03acd3a38222f4029c2f8a2f7805c224d5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
