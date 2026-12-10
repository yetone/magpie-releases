cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6107"
  sha256 arm:   "5be987303491a36c0cbe359d83dedcd10c3f418471849502394e3463c1de0285",
         intel: "8a13909926a83e6a0945c6224b3d40c28d1eef5fdc744c4c0413bb707ef1a744"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
