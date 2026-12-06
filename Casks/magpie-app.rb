cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5823"
  sha256 arm:   "cb6a14f6e5f8ac041630a77184e93e14a3b1ad8ec0e8840593735c1d5b688b10",
         intel: "0e041a959e0de261a7abf8aa6fd1407f692a11c3dfdad95e6506995c4234420e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
