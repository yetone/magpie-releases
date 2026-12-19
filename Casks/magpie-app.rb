cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6760"
  sha256 arm:   "0a7ed812b2d4c6aacb755d581e58826c83d9a05a16fe517832a16d0101895c34",
         intel: "fb27ea3edb6be9eccb68fff19c0ac786813024b6ffe6f0fda3143628bce4936f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
