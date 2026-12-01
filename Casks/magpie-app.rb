cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5309"
  sha256 arm:   "43bef41234df712747a4782a72e89a2cc6c830afc8be21472dbeada693f2b9e7",
         intel: "b8798d560d4ec0a1036e59d2138a371585c45b6e54e2c8442ef6fcfced2f635e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
