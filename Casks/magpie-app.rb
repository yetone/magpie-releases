cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6337"
  sha256 arm:   "7ebd97226713116800c76b160222e3c91e2bd82b1fee7d2993bd35d89d7ac9ff",
         intel: "256ff711d2ecc4f24a4bcf29e8eb92f8fa954458c34fa9505bb4bcad9f29f650"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
