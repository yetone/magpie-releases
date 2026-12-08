class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5916/magpie-cli-darwin-arm64"
      sha256 "68593caa23c564f035a02b4ec9fbe087e21922ab8239e88be50a2e2817be62bb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5916/magpie-cli-darwin-amd64"
      sha256 "778f11ecaa9a9f556d23489b9277fc5a57cc42bdb12e7bd5afc85d077ca03382"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5916/magpie-cli-linux-arm64"
      sha256 "ac7b48c69d8f982f465161b5587da28833bf45ca94de6ddd535fe79878745420"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5916/magpie-cli-linux-amd64"
      sha256 "afc290462aef937fd170421f0ebfc03069ee880170b7f0ef8982c3d98ad4fda4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
