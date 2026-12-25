cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7588"
  sha256 arm:   "d26e7c347958c297506f09a90847f7edd8302994a991eb3e5d6a0afc50c09e32",
         intel: "c7c05f7cb11b24d7ea7cd9d38eaa92354553eab4d550db3d1a59d31664feca63"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
