cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7702"
  sha256 arm:   "41ce139e0b3c4c1be0e8c301a8305050301f044bf9cde4641c10d87917a11977",
         intel: "8efeadf2162b478ed18e348cd9199bb96a8232f517b015df75ebcf8b907f66b8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
