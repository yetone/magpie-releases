cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7732"
  sha256 arm:   "8c31abc3cc9a8e7a51bf8b8a0a67f3eeffcd8fdb8e68748347d2e1fe5519a957",
         intel: "849fb306f20ff7eae792813390b485414422f38eef52a96fc1d006303aeb37d2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
