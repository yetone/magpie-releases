cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6199"
  sha256 arm:   "135c50b5bc548842dfd8d89394b992ee020830a405cd7b9c71dcc4e350fb408b",
         intel: "9b129f79a09e4132edc3106d7a4baef6807b4bf5c317067a31be35a35f86e179"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
