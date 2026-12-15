cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6596"
  sha256 arm:   "6ef6836f10b2302893cbfb9fcabc08560e41880ed2776d37c79f1367b246a83f",
         intel: "a903c359ac9681149241f790c6bb0aefd340792de015f475d7d20b8dc1454600"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
