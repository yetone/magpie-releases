cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7490"
  sha256 arm:   "81123208d1c893d849f87a147a809c2e9f3e3269837f907cace4ab1eefbfdd32",
         intel: "fdd408206fee0a10cadc4bf2296eb0f4f0d16c8c55fd3203e6db00d1f4ac1899"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
