cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5918"
  sha256 arm:   "d949f9ddcf3415cee4bf34a5f15c74102d210a70c3823261fa1ac97b73d86a96",
         intel: "9899a1a62acb9d404f8e5e28d69f6f8f9eff859e31c58b5a80201c460df93651"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
