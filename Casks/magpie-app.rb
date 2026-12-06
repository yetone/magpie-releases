cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5822"
  sha256 arm:   "86c6ae7ea9400757152edcfe5b031037b3481c91a72414e72dd4cfede44a6185",
         intel: "c3bd1fe351d1d012d6e94f040d3d04131d549f397d05b48dee1b75587f799697"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
