cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6487"
  sha256 arm:   "15939d7a7a58540b5ca6c9638238f6a584c40320c8d38153aed21ec06fb89bb1",
         intel: "850e4e1100194b1cde6d238d818f744c82bbac436db25fa20607b085a42d702c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
