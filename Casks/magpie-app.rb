cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6156"
  sha256 arm:   "ce0062a5f74973b9865e60304adf0474244232377bfa4840348d4445ab315bbe",
         intel: "adba6c2884976029052009c00c6d549caa4d8dacc10770fed143ffb691232acb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
