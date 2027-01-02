cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8259"
  sha256 arm:   "ac306ec7187d34d5f6c9a73212e48103a0b1ec0ced78d1aa007beab7f71c591f",
         intel: "b0322518b46486277257cc0d8e929e57570f4e555cb257c8a12b4c94ef8ec3e4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
