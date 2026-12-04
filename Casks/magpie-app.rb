cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5626"
  sha256 arm:   "7f036b1a6e7a320771326f96d05daca72297277e67b12b96a018fcb87ed7b1e7",
         intel: "bed74eb18ea48482be87527f27617c217354d1e25d42f24e8011ce943a5e7ec1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
