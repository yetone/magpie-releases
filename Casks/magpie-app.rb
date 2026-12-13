cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6375"
  sha256 arm:   "917170bb658479cfda605ac43a4b7eeb40d388b33c3b3558a3d24c666e024184",
         intel: "b5b6b12564b5c38b890c4bb3d2afe17cccfdb632a60e5fd1ce6c4af499ffea23"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
