cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5953"
  sha256 arm:   "62d5d77c8db385a90177c9a51bf16d2f6721c7e04cfd532c3961a6de15a504ea",
         intel: "44fb61f446dc57c3769642365f59cf5733189c39df0c5fc389a2ebdeb2b34744"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
