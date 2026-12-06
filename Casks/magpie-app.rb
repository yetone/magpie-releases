cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5820"
  sha256 arm:   "c856baac00b0e39792bac726aebce45fdafac21fb77ebdd362328da5dbab97b7",
         intel: "04345ec3331ff73c66cdf5ddfbcfaf171e48cb4abc20682f8a3455d7aa5a3582"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
