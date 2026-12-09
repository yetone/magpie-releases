cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6006"
  sha256 arm:   "c081f8ac25ea54408ee5c1e54239e16cd1dace7283d4a1200a6eb459273bd7ef",
         intel: "719284fa661259b1e5075807c34778159d305ce5ae25e93a582029619ead6464"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
