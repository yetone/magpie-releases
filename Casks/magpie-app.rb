cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7551"
  sha256 arm:   "69c5d8b9e54176dc57d03254e67324246920a529a3b5015ca6244275a2b2b0fa",
         intel: "e8bddd181f529202ff3c86bffc17b08bd0e61f3ce901b184d0ef6f9f7af32258"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
