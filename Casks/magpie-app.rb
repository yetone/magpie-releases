cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6746"
  sha256 arm:   "b464ae5f41d19b2daf8aba3ef7c7c6bc4e5a3bde721e5dafcdc645db82afb191",
         intel: "e1b1e21255b9a2b4fbde465e96bad54fd2aa49849664cf8e10e72dcb356d6b45"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
