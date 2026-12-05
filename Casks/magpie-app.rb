cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5733"
  sha256 arm:   "43b93b0f0427d62052f7c3db435892a770139f35a43b920a7b5554069cd11514",
         intel: "e2617b040d629431949ab65587bae1789f4fc824bfa3cc0cb6220e4d1e565128"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
