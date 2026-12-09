cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6040"
  sha256 arm:   "49c7cf3de9d5d4c10043e4f8b38b9abb65937b7e134cdcb91c704e5ac2bce034",
         intel: "9c1f25f8220aab8a45cdb1f3328419b33fd4f6e32cf3798e8e9261fce6aebb87"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
