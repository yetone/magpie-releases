cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5459"
  sha256 arm:   "4f37ddf2205b83d2212770f8ed3bff2a0fcea94d4b7bc5b56f7337839d0757a3",
         intel: "a505ccc9390abce2fa9ee2abb022265050f651bd701705dbc54607111e9891ce"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
