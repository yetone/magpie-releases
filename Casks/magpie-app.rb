cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7695"
  sha256 arm:   "82499b3642516dd6259c8e41217d219e40f700deba56b653009b934d41d0e98e",
         intel: "13143a5014e7879d05ce3a981b7706ae6014a576cda1d2e8430bfa84bf52b7c4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
