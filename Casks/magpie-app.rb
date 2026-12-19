cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6818"
  sha256 arm:   "217b9f6863df9cdae3e38c76801cb3ae08aebf2dfc09b0bce68c4cc158edc992",
         intel: "6170d082b36fc81852acf99b188ec0b695572c5004516244a3d88525448efe24"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
