cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6266"
  sha256 arm:   "2dfe51a3f7ea18782f8e528ca9412636d34eb02ba47443d896999bf170a8c018",
         intel: "4f6fc461f5dc6b6065baa38aa4cc801762ba158467cf200456bd1861d5a755b8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
