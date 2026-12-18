cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6694"
  sha256 arm:   "4aea3e9396c82b8e3f26c66eac138ecff17a2d54ac11193814ef6414be6f529e",
         intel: "b546c3a0a9f950449ef0bc8029f12525399c3531aee2fd5733e57f5517feba77"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
