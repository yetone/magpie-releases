cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5566"
  sha256 arm:   "db9861c0b27214b59f39ba4ba295cf8f4b02219e9aca5d04c28ebd1e5b6ceeac",
         intel: "04632952132bbca784f86b55c93724f2fab1761b605034b70d9f421f9a8af97d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
