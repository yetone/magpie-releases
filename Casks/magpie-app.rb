cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5101"
  sha256 arm:   "71a9169cb1a19b3f8880c7a2e237f4f99d25879e32212216e70077a63cf2bc32",
         intel: "4ea8e5e4b8ea1c01c623cdb5deab82a9a0b9a2f74ddda47492ca29896f1f6d41"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
