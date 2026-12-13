cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6410"
  sha256 arm:   "b777d78c2b070a1770328c2069a9cfa535eb2fba3df2f5f2a86951ed44eb0025",
         intel: "4ef34ed5f9bbb8b4e6a560678dfd2f5b785bf2e477ec7f0f5bc6279ab6c796b7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
