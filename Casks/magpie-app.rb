cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7555"
  sha256 arm:   "99f4b83ae97675ba3ae1c6dd6a3c80510de947fa5f1eab003d9461416791d1ea",
         intel: "ed8b0e7a67eafb149a6f074389bc68e6350e234928f36c1e6748478270fb79d2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
