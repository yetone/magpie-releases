cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7880"
  sha256 arm:   "8c633e11f102b6004dfe267fb6fef067afae71dc2be8c666805fa67bab37616a",
         intel: "9dbaf6917cc26b5bc8693c21191375ecc82dbb14b05ea8c909e0c8b032fd82c6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
