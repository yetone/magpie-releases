cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8265"
  sha256 arm:   "44d3f595cefa46aff3997771fa8e5501aad660124c1c651363e6fe96a6be2364",
         intel: "41e5112273cac79340f916249a0419be1e0bd7ac4fc3ecf23598055be8b4fb30"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
