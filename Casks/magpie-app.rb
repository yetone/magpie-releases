cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6362"
  sha256 arm:   "913cc3dc72996705510a1b4507167e004ce2f015a2296a4711de4fefda5b2fb3",
         intel: "fe7da0f250bd72858d92651141bd34684ef8830a28fe4671eee091dd2a42894f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
