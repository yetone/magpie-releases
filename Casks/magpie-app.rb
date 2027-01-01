cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8231"
  sha256 arm:   "bae7c18505f3927fe3d712c66606412330e77f3f7a0d8eb4f0107b970647d9ec",
         intel: "175771a343b407514921a7e216d6d6cb4d65548039469136542d53e1d447d46f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
