cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7834"
  sha256 arm:   "5a365c3f40256eff9c7ddf410041af2f733903847575c88120d5f8e9a32c87ea",
         intel: "3dd87db5f97ed7150cb0a9ad3719b06341e91b48a31c8a853073d4e58506eb10"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
