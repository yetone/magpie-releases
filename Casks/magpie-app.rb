cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6894"
  sha256 arm:   "d8189f84fe09ed70c3cf8a8067be1c5b8fc0331cd4d253e07564fd6146a96db0",
         intel: "6a1dbf9be11a9e04fa6e3c85bdc5f641a71f92f145bf580d698c9025ebdf8deb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
