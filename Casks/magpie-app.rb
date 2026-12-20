cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6944"
  sha256 arm:   "74c60fba86341b86fa60ae86eace2d9ac46052598e0fdcf9c69b33ae447affb7",
         intel: "f183b45c46238613dea0869b4562bbef71ad293237c294937c6f6b6a630e19e4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
