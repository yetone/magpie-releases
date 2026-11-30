cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5217"
  sha256 arm:   "4c9f4812897393b8a8fa713f836cc7d89818954a02ad94598cf2478ab1487ef8",
         intel: "b7cd1cfe6e723e5489d9651434e0d922bb101b92818f71325d163facb0367f1f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
