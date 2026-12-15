cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6541"
  sha256 arm:   "938036373774a33eb8f2f7daff96e48546274a3042c576aa14c4564ca3458300",
         intel: "b007f9508edb179e440152b865b25ebca4e3033f5a0fd17915458efbe70c6ce7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
