cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7019"
  sha256 arm:   "7ec1f552178e9fc0f746c6503462baf19525339528d1b182ffa521c78411daee",
         intel: "b88507417e35a0ab6b1cb3c6fb997f77a4786775f28cc0851cb0dd5340cd286f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
