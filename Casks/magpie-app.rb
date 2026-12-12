cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6304"
  sha256 arm:   "04192503010e8f9b23130f900caa967c318887f2790f0218760237fbb5568792",
         intel: "7eba1994bb0475f446fa828741b6443296d1d13070671dd12d1bde6dc60f57f5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
