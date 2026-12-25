cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7703"
  sha256 arm:   "da1412b774f1c824b3bf6cc608671cd81eb7d209ff996ff9b184800f26231dde",
         intel: "d8fc61adc1203e1e1e9dd8f300d167058611f766361c413a7dc5eb325caecd8f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
