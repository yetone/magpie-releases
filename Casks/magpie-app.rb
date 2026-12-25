cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7653"
  sha256 arm:   "8837541a8500d46488cd81af814dabc425b4f2ffe6f8501b4df6811297d759b6",
         intel: "b7e32e542b2626cbb26bc1ae31cd9813f50daa30ed39c1dbdaa4d956db8f0d5a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
