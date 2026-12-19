cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6762"
  sha256 arm:   "b66dc158a9885bf6b358608d7360a1fa812e1149605bddb456d1dd9671890429",
         intel: "533dd7940bb4823ea02c3b76753c8f930bc5243b800cb919d9a50ea16cc5882b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
