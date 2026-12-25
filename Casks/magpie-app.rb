cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7611"
  sha256 arm:   "58b66d8df334f75fd132d41938ccc9df7a7067829d9503e5a7f2324c48a84bdb",
         intel: "74e54dbdcb9c766baedbd667ad44240ab02963f39a8626e44ba38220bbf16b9f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
