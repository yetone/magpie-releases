cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6086"
  sha256 arm:   "8b8c8fe6ddad8b001730e17a12a4f07ebc1ff92fb016cc6b64fcbb52ca2adcd8",
         intel: "2c278742fdab40076e5a067bf29cf679cc9c4ca3e74993f5d1e5ea239e596ad7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
