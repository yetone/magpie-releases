cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8280"
  sha256 arm:   "341eef7d3b35f3babf462928df0cc95c96615fe0b4bf7f4968455829017d86b6",
         intel: "ca8d10386ddc82c7a19b7359062d4ca060022d31cde315e7547faa2dd5ef69ee"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
