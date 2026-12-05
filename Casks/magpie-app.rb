cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5776"
  sha256 arm:   "dcc4e15c239ad3d60a11c72c2b96c6b6616dc7c2e944fb86fb6220f4280d5d2b",
         intel: "dc5077d03068c46735eedf8ea231233125e876221823650b49737e0f78def537"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
