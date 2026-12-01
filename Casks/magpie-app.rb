cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5276"
  sha256 arm:   "73de2f855600476a601361f0b576e01abb27f3aab2515364871b8164ef2bb6ac",
         intel: "01da202cefa46410f1e5a86e92eed318c9cc40ac1ab0f7d731f4d8523c5f0c52"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
