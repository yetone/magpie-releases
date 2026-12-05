cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5691"
  sha256 arm:   "a3b315393bd81fa3de15c31f201d66a0682dd1221a558e1a1fdd019e43813878",
         intel: "f6ddc24b8411605248239a532ac2f87769b483482247ee56ef9462c969fff713"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
