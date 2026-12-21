cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7016"
  sha256 arm:   "94a3b534ec9ab838b1fc0525c2b11282cf1163fb74e6c2b1513a137a778cfe41",
         intel: "6801595dbe436a66140f73d236a77a3fc3cf8553cc4f24d65131b880c191ae0e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
