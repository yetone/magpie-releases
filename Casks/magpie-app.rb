cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7409"
  sha256 arm:   "6d1de1b0a625bd4f4139783a528a934d179af6ab70ae2f554cc124b56d456f96",
         intel: "1a8b3d35adae0b3642a82ab1aed9024efa6a852a4157c1aa9f724fb9c9153abc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
