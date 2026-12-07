cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5914"
  sha256 arm:   "6652cf6795b3d4da6e41142f7fd9101e413a8a41ed4bedf4286d5eaa04922ea4",
         intel: "4ae92e27d7640823c2e341a001078570c88cb1d6b04e0887756292309ce0a36d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
