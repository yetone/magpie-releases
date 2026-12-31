cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8109"
  sha256 arm:   "1aed7a3bc83ff151ce1ca6ce8ad7b42a4470561bcd7aec34d1fb02fe35c7a9f5",
         intel: "446e3ef666d9afb303a8ef0699448b529e5ffd1233b75dfa80e272bbab0cbe2a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
