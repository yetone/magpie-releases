cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6442"
  sha256 arm:   "406f9fff14dd3572548b4720dc33e237ac598ee672feeb21d88187709a2bb86b",
         intel: "604f9d4d63ae19d51b34902b3f32bc896e7bd1f2590adf99031fe71f4eaa3b2b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
