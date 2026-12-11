cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6207"
  sha256 arm:   "d5daf25da8fb63ffeba81cf73628d9bed02f7939d24fb90542a8c801132c15e9",
         intel: "7fc89410e579c9dc890572062567abe237977fa4f066b8e91a1b3e448536f805"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
