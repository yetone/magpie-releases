cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7569"
  sha256 arm:   "d5280d3c934f438381776c7598af648eab5669d5dc34c8f4741714d33bfc89c7",
         intel: "eefc430d5d74c38ef9d69c2f711c62ad511c603012a2e186a0ca2eee5e6e5acd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
