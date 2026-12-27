cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7888"
  sha256 arm:   "24461f113788849db93c559a5747f8ee0c463bef23476966be141bc8d37a277e",
         intel: "ee2ec16eaf4fb2fc4c06cb2b7fbd8de1bcf4cec22d170a537bb54b85818e98a0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
