cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6038"
  sha256 arm:   "9dd90f416f6fc3a458b88477fa191e4def474cf333d47fb4747ca9011464e36e",
         intel: "b16a6145eed5e94dba80487dfa8f15fecf2a2e6acfdfcb9d2cbacc9a0fcedb88"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
