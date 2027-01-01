class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8209/magpie-cli-darwin-arm64"
      sha256 "f9cf42d50021cc0209e3356e128f159354fc1ce054834f40794803a7e76969ec"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8209/magpie-cli-darwin-amd64"
      sha256 "19eb96559ef01aa1fa389533381f9418fa188c4403bac6d36deaa82ebc795f18"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8209/magpie-cli-linux-arm64"
      sha256 "bc2afa001ddb4682b85daf6aec293fa38e0a46e7d010db643661ca817ca591a7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8209/magpie-cli-linux-amd64"
      sha256 "7eced8a92abef919585616fc1f44c9689d492ebd6eea1b748e7b3e8636dbd048"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
