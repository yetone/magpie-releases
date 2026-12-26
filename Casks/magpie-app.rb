cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7748"
  sha256 arm:   "483621d2218a75c86f30d3df8c6b067a982f48bbebb5811dd8f65e5dd099e59c",
         intel: "2aaf6d9966dd76161faecf5a27c1ffdfcf3e68a187024567cc09856d80c2bc60"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
