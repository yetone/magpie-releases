cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7572"
  sha256 arm:   "0669a1bd5f4769fdb5b4ce1eb076313472b62599172942656b78cdfdcff4df8f",
         intel: "52c37f15d2670a4dc3e27b44667c839f304008bdaf1e41d00a5e020b732b7328"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
