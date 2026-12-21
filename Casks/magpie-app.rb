cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7014"
  sha256 arm:   "5baaf582c2ba29de0f4bbee51d0509a233c994f0f8635c74903c04efed917d03",
         intel: "981711d3723ac50b94f290365fd6867bf707cb0f80a8693634203ebcf43619a2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
