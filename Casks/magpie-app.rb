cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6416"
  sha256 arm:   "ce01812eeadfe812c4fa1a05b85416b69ee74bcaaa6049f80c58526d52321498",
         intel: "e7d692584418ead95e70a5ecc5fe34081e91702c59f697544bac118d6f4b3fb1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
