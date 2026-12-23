cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7237"
  sha256 arm:   "b628e0588275e519ea36ffa487eb72e0621caaed3659142a68531e1fb44fb889",
         intel: "5eae350f69bc75cddfc7781d9313f643f63218c6c61b4190a6230da22d67a809"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
