cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6752"
  sha256 arm:   "1a6062884eadc8775ca94301d39eba04517845cb34336a6a65d799cddb02a620",
         intel: "f25383681d6c84f2991a2cb94e5c61d347d6c5db72e3fc31552b97e241941f14"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
