cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7608"
  sha256 arm:   "89bb9273fa042ec4379cdb5a64fe0218e5ae7b498691012a59e660f5b4ccd0b2",
         intel: "5782b4821cc280f9eddc9d5067c1654e7864074d00046c5de80ade48ad045242"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
