cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7230"
  sha256 arm:   "ce97b12c35837071975c3619a4a9c31951b0fe825586308453550a945214b976",
         intel: "9f8f251fb279209b4f8c8afd2b19c8d722f293e279e985caad1b50460297fada"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
