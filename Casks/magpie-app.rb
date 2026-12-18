cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6666"
  sha256 arm:   "472f9eb6a6c4ef3b0f1ef5b2e9232d48a0e47cc293af644411b7d95e4086b17e",
         intel: "d548a99bb6eae39be20e8618c2468c2ab81b0b1c35af2872985e678173c1c350"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
