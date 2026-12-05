cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5712"
  sha256 arm:   "59404e0b805cee37a32d81d3ac70fc63cc6fcab68c686b52f93018d85402ca4a",
         intel: "50b28f9b38151130e826c1143f1f4a9cc5244b2d45bed563aeea53faaf6f49af"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
