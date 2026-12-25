cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7560"
  sha256 arm:   "b270e4d27061d21883ac6d95bc8bb213ca246ad0b85ed3a1adfc4dfed64a2d7c",
         intel: "ca84818462929d7122e805d54cb53016bef4484203799fa4894f70c8b33cf27c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
