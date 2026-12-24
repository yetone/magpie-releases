cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7415"
  sha256 arm:   "2508875da91a644cd3c3587de07556a38b608c908e80d42adae154066036ffbd",
         intel: "2cb510ef62b39214bf08708c7a91df3b2ca635bdc55e83e8152f8f1187469791"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
