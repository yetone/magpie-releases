cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8033"
  sha256 arm:   "59ba1d1d9462271e105e50b491828f839701ecec32b326ccabb1e1b3c78f8983",
         intel: "b38fecc778d520d342364c8adf9a8f32a9f7c9393ea5503bf6179c73cdcb73c6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
