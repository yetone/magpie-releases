cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7909"
  sha256 arm:   "c54ad9bda4a0724233e300945bfafd0ecee5799a1d182da1072b712f3abf9608",
         intel: "73a0e7e807c9ce61b7062c7bc5e3532a80fdcee67448c8806efde926f9bedcc9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
