cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7879"
  sha256 arm:   "c2529349f5a4725b1f4325b1510dede4e29d690741d097ff8030209fa817f40a",
         intel: "33ec54ec0ef69ca1feca74d6610781dca226c6d2b81476ce99f26b3af3a08f6a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
