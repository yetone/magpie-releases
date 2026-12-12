cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6293"
  sha256 arm:   "d4f9a61e65da958984de0ed8c0e6387262e36abcc3f0485d53906421aee3a211",
         intel: "0ff9f460467ff676573b78a32ccaed2657c653052d19598056fffad0be250454"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
