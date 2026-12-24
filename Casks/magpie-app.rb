cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7402"
  sha256 arm:   "e9306f0d6dc6013b06746fc29d1c05fa06a0bb61d92aec151a668f9dc4526e2d",
         intel: "eb9f85b15e09b2604123f02a2242d412091146d7f25d1a940cb8a0739c084d66"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
