cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7129"
  sha256 arm:   "5a23a148c9e49103946d549f37125575df53630d99a4cee7ece21e437e8098b9",
         intel: "d0009150eb440b8cbffab06b4eae6f91b5d6e89f846bcc1e93c712b0c072b7cc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
