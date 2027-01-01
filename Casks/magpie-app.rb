cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8190"
  sha256 arm:   "52e2969f36d48bbd6e05fdc597197db64682d62f2b70871f8563a304b5b30029",
         intel: "2eb6d7464d51d8b82587c93b81e51eae7aefa03673fa74830b2ec74990218188"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
