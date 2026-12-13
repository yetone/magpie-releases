cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6406"
  sha256 arm:   "d2db381c76f7af5dfb0149c83da4beb1c99b6914572d7f8373d1e4125230ed7f",
         intel: "38efe5a0aee15666f08ee700035e7c44a6bb6f527f7cdcb6e3fbc1d4b5ed8645"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
