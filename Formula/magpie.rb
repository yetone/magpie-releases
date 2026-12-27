class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7832/magpie-cli-darwin-arm64"
      sha256 "ba523f6deb7a287f1f344bc86a94a37cc045b1299532a8a6710fddb049095157"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7832/magpie-cli-darwin-amd64"
      sha256 "b1c6ef4df54a0a27368455daff83db3dbb5a71d6a87d245afb802406e6137888"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7832/magpie-cli-linux-arm64"
      sha256 "70168697d982e39c53fd4a0e934b4b107daeb55607f9d89565334334e4df2e92"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7832/magpie-cli-linux-amd64"
      sha256 "72f7945940f53204c5fa0b2fecf4e4d64e7aad647730e8aed23b224410b3e292"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
