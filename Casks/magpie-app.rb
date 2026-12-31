cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8134"
  sha256 arm:   "27e1e145414920627e5f3e218993cc757e5ce87ea5b82d10c3eb08a6a5a8091c",
         intel: "d317d47bc35f7d2fd7cdd4b83829eb1c25098b0b88899db95b53ccc066d4616e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
