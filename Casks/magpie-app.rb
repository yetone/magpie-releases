cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6687"
  sha256 arm:   "6108752c747c10543f2ed532532eb414f3ad173b77722325912b1d174c4d6c88",
         intel: "a0245d2daa6aa6c0b9510fb8697e3820823aa3f56460f3288f204d620a638801"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
