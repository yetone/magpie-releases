class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7942/magpie-cli-darwin-arm64"
      sha256 "db9bd5865a63834a016dc1b541f5732a4da1c045f413ceb2be5836c4971d1738"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7942/magpie-cli-darwin-amd64"
      sha256 "1b6b1188d4c515b495291ac01e2fff7eb32c8b0a68bf537ffe177dcdf5469e59"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7942/magpie-cli-linux-arm64"
      sha256 "46fc5db6d890d49533dc0722aaf13b1cfac80a14992ed3afff1c1829bb8c395f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7942/magpie-cli-linux-amd64"
      sha256 "073f5ec30ee54c6207ff25213652fcfe97e475c41e6144a5e0502fac0ed7e02b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
