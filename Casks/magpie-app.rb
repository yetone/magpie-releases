cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5252"
  sha256 arm:   "db5db4e750da84c63de684674d1a0ed25d85f3141f4dc957ffb5700f968aa26a",
         intel: "b9f33b0d32af6052d3ef870582c8db71eb0a11ab66748a63a6cbe7e17b20197f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
