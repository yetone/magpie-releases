cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7367"
  sha256 arm:   "4f1f5238e43cad27e2f97403053dc65f249f2b5dad694da6bea232d7483097da",
         intel: "4a1c5b2189c7ea49a804b8699a001438ea961b4bfd943b2e75e7a7f46712b9b5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
