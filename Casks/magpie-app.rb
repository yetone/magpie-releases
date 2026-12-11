cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6251"
  sha256 arm:   "d851004530f59e9c0c6eb198bea8674365a63ac7862ab07d9e2d697f3991afaf",
         intel: "5a0eb940a6560711ff1d1c006696919f277c2038a3592aba9d9ec13892d2bb3a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
