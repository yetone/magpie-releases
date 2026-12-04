cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5592"
  sha256 arm:   "f62b0a59220af97924376b03c15602b77202434879cc40c9f96b7003520d8bd8",
         intel: "39818c24543c8c06322054561e54ea14296f2035fe193ef719e16bca0d113f9e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
