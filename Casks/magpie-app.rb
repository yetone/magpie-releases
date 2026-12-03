cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5524"
  sha256 arm:   "8c330ee7b04bb167414a6ee95b788db262f6b1f0e4ace11ca307f8963b9748b4",
         intel: "0da440ce6eb2a2afe843c852c710664239bed8d5d21c664a1e1b5d978f5d900b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
