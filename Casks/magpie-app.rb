cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6994"
  sha256 arm:   "b8d55b355ceb512666f8f383d57918412d5e93fe544c4a62ed9af93e6d676ce0",
         intel: "9fa9c25828259d60fdff200799527973b7bd0438bc0cca4b91a863d1ce6b11d8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
