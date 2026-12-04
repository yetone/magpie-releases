cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5687"
  sha256 arm:   "b57b051d2646eaa27f94433f57ba6e92b402e0d6bc57ce2e7f3cc45a28b65006",
         intel: "8281f19c4fc4aeaf60de54ab8180f070f8f377b64ee4cdcdea84bcae1c1d70cb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
