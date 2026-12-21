cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7009"
  sha256 arm:   "c8484b4be594d100cebf19da43ef33270e8aca7de8df2993ce896d538caca75a",
         intel: "02615c5b13453d967fecec5af77af9ae12af218ccf97f3a30cb8272e074cef5f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
