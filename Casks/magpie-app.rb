cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8235"
  sha256 arm:   "94eba12705646c9c582837af0f73b6be58712a28dded4d4a0fd597a7717ca86b",
         intel: "53e6eaac2692174ba935508e31f969c3bb708b3bffb9e14eb2291541b7a54f65"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
