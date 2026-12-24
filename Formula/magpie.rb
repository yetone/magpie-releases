class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7428/magpie-cli-darwin-arm64"
      sha256 "2b273543a98d33ffb0e5334581e777af7fdd4a2b0ea2dda6ba97584026453138"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7428/magpie-cli-darwin-amd64"
      sha256 "9594bf6c06140c2cc3f944d7c24fd8abe6eee0d25166e52117690920645cb7bb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7428/magpie-cli-linux-arm64"
      sha256 "30fc09b2cce6282cbb15104cc8992acea727f34600e0c7016c21ec1e5dc29189"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7428/magpie-cli-linux-amd64"
      sha256 "085163b4b666d32dd63efc3ccc0799e7a497e2a17ba47981062eff8010d9527a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
