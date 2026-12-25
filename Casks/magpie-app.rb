cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7554"
  sha256 arm:   "fd1552c16f06a88ee5fc5deddd241007839358a84762520175005065d1c2bf14",
         intel: "36cfb3fcb9e15c6aa2897a26b20e73abf1a7029a419fcc381f1aefe66ec3a43c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
