cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8048"
  sha256 arm:   "72a0afe2f1d900e20eca4ae3aea09877db19255b55972e9d42081f92a987e41d",
         intel: "dd6254badc46bf8d42b91ce7db08e72e9680866e65c2aa7ff574abe72015cbce"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
