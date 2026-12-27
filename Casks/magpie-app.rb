cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7890"
  sha256 arm:   "f2a3264b873edb4e8392c3b8a5ff8c3443c1b357e111e09970bc6df2315a9306",
         intel: "42b3a6750d72aa7a3d957e9f5021e917c571f29523e1628be44e8320a48ae442"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
