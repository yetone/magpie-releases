cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5760"
  sha256 arm:   "17a633925c71cdcaed06b27d5fbc3ef27774c3fdd65f1755f98b82db01e8620b",
         intel: "1b292dff82afcd52bca7bd9a4c87c9867bec02a5dec16a453c0892e0d6877ef7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
