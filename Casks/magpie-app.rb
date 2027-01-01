cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8234"
  sha256 arm:   "23f1178a16f670c1df3bfb78ee7b50fd19ea0d96c975e1893f4d5f69ab6bf9a1",
         intel: "c22cd85771800a7b4d4ecadc10bc0ffe4a8749b43b8bd5f62aef03c50cd90cda"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
