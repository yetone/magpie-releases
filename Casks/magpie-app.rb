cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7536"
  sha256 arm:   "c903729db17d23477802a4c8ff4d1cdb03217e10b0cd08707e4dccb4479d11a5",
         intel: "6db2da63ce493f219beeb98050b064fdd90038bce7283a45b93253510b93b3f6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
