cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7682"
  sha256 arm:   "c1fad4add6ee7da60fc11a4f32b018a8aa96121436b2bf18d617c5900d92c15f",
         intel: "aa0e8a22a000d2221339a335fa76c19a26fbf0296fa38863d45527c5555fdeed"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
