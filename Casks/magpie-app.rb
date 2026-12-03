cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5547"
  sha256 arm:   "e7e85f7e54a8c7e5a2e74d75beb42af48885650b58452b31b2b085edea9c8488",
         intel: "2eaeba03bf9bb4dd71f09806b494098993a7b93b26e733ce46d54eede2d0657e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
