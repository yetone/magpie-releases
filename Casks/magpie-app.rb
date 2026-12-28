cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7898"
  sha256 arm:   "b4270fcd78c3a4c918e5a4d22e9a564581bf9f8bc0425bc265543cb220a813ee",
         intel: "c92772b11875e50c86a335de8fd5038512f955eb5f52c814297ba4a240e065b5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
