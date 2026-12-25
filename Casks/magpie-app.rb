cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7637"
  sha256 arm:   "f3b480a04f9f22797b52c694968b7396cc954b1e7ffaac5714efa7e5a6f18250",
         intel: "b21e911ded99298b8ce271f5c2d9289ca7d232cba413cf6eef9be00dc4a7a2d6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
