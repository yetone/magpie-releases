cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7278"
  sha256 arm:   "a336ba37b84506ebf6e9ab9818bbd9f3a144fba34201b983ede094d93b3759d9",
         intel: "012da309f666b9f547e31158164cc75dd214cdcfbaff0a67ac0e7e8aa97f0015"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
