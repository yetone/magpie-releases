cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5281"
  sha256 arm:   "686133f2ef8f8a28d75ef9c9e89ce4fadde42d9a1e20e7300892c6580a1928e4",
         intel: "1177a560a3bd0d186e6f12d5899c5e5dd8735d21613a5a42fb01035d29e8db4a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
