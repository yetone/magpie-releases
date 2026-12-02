cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5404"
  sha256 arm:   "594a8f6000d9b020a5d428aa9e2b47963a563d7c73144e01795ab96b9f7d21e0",
         intel: "c1b93324c28ef2d68662c3121fe97716d7f32fac8937938317e936de63b4af5a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
