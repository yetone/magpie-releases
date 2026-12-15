cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6490"
  sha256 arm:   "17b44ffb4e95c263b574d64d2d94364386287c13c3a6d80867b379609c433117",
         intel: "66d2a1b4d6dd7d9b59778904732dfcce9d9de7024da7ec83fc913c1b0a3cbae5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
