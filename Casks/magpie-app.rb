cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7353"
  sha256 arm:   "96d78fda1f9c6ad3a294a56326db860411dd83e138a96a9ba479096774c293bf",
         intel: "aba7d0e0c85ded0943d3a207a9a30644492901d4bd3061bba628a6ed532bd3e8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
