cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6654"
  sha256 arm:   "09aa8fe9086b18bebc6548e96247f4ec2d69e1ec905b09353a8090a366caaf12",
         intel: "3892e1435ab3b183d4f69bca30740762045818fbe8477e58901a4e8ba36ada46"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
