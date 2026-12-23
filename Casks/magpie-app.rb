cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7206"
  sha256 arm:   "87017e01d4c6f91573341082a4575da8a215af6fc6118f624d496be217f46a85",
         intel: "ee11ce15ba8563a5374597d15b8a61c666bc40d61d0ac63c5b8c1981654544f8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
