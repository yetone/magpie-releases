class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7335/magpie-cli-darwin-arm64"
      sha256 "df86b6ef31cf7449195242a495210554fc56d03f6ce1df2b4cb1418082ee0af0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7335/magpie-cli-darwin-amd64"
      sha256 "e6362ff377e6d2c6bf2146d5bc02e82ff5649fef68461e6e2e0dd8b3e3d2deba"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7335/magpie-cli-linux-arm64"
      sha256 "4e79777db32d11a4d854b9d693a107935b530cf7434b422754cd502f18950909"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7335/magpie-cli-linux-amd64"
      sha256 "a760fe25c4d2808072230c0faf3f2b47cd7230d3dfdc33192ea708d925441d55"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
