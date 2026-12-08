cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5948"
  sha256 arm:   "74f2cf2a9353dad2458d317ad44637310ea4da13a175382c92337a0b97e2f728",
         intel: "f3369cfbed1f33cf260e1ea34001ae215f33dc58001cfd6729346552da822d84"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
