cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7953"
  sha256 arm:   "23f3a5169bec833df543dbd23a9f3febd2a9b3b292a8f1dd9fc15e54c47dfea4",
         intel: "277369430db3f8527997bcedb22d843dc1451e6cccf5e9724a98c4614cbc35dc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
