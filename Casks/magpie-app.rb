cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8191"
  sha256 arm:   "116305333a44f2fa9f0ee7cec70c0ace78360228064b1deade209ff62922fbc6",
         intel: "482bb8dd8700b55fc1db17fd413a5f7c222e6cae31a1e99e2b3c0070a53218d4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
