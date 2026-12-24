cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7327"
  sha256 arm:   "ba51f2f6c5e4a0c4614348ac4e488969927b73f0d553f92264caf4ffefe79150",
         intel: "77dd42f2bd33776d30fe8649a6b98197080fd7a85db3dd0cc42bec3b19151cec"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
