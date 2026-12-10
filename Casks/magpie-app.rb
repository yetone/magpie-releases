cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6141"
  sha256 arm:   "bafad890888922258941d4abdc56449fd7fd31dea55940c2a7a58ba5ef481e62",
         intel: "3f10d8298801934b8d44e6332e3a0ab2453582bb57a7e1a8a2b0aed8fe01654b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
