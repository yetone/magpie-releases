class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8177/magpie-cli-darwin-arm64"
      sha256 "11cef4c22cf05d2a4c4d53c867bbe511fdb35e0a8757793a9abef124e999ba0c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8177/magpie-cli-darwin-amd64"
      sha256 "785ba296558148a9c3b2d42c1c7d1f9ff47486c692bd66e2474f554efae3e6cb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8177/magpie-cli-linux-arm64"
      sha256 "7cbd1755e32e7643919917be53372f8a300fa8e8dde3edbe792df88ef5ef8756"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8177/magpie-cli-linux-amd64"
      sha256 "3c9ed2df8eea5c9a04ebc960c72d1d172068f9f55d61e4e7ea4a7c8778bf6cac"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
