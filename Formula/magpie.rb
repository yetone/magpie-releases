class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6057/magpie-cli-darwin-arm64"
      sha256 "9c3d55aedaec2a72421700cae4beac73791d2e22283cb6eb0830f6f8f2f83223"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6057/magpie-cli-darwin-amd64"
      sha256 "3251d67c18577e23cfe45329bfed099867b3076799d67390774e80584d63a5f1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6057/magpie-cli-linux-arm64"
      sha256 "8dd58abf506128d795678e422a4348e2aeda91b6ea860a9f12e9efee53de1536"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6057/magpie-cli-linux-amd64"
      sha256 "1f8a8f87d31771e191e206f0bcfa6b7d5dbf21bad361ee7bd79945441fa5f526"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
