cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6123"
  sha256 arm:   "a7e50982d101f525dd1e829e77439e0466b70977080986a33ef8df44f659c3da",
         intel: "c49c3d463f3243e4b98726373423681745601569fb036fa11659fae5e2533137"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
