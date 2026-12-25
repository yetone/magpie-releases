cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7647"
  sha256 arm:   "6ab7f6892a1163408891474bef461512b5a8513a057ee865df1d94d96ab7e919",
         intel: "9286d683ceccaec91a8c35e4ca42b6d993243ddfccdb594146da37e1e9c328a7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
