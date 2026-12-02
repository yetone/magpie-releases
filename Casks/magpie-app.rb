cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5367"
  sha256 arm:   "fbdba33eea6e774bdf73d37707575ef6c0f7a5223befbddf19e640ad62f8eed5",
         intel: "607dfd9b1173d696193ecd06dd227df5cffa82d00c55674045c3f368205dcfc9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
