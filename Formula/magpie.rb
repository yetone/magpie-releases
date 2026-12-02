class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5412/magpie-cli-darwin-arm64"
      sha256 "fb79dad54351044a07a5138b79ba80197197bc564ea4e39ebb51c97b90ace4f6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5412/magpie-cli-darwin-amd64"
      sha256 "1f1b94588e29804febb5a5af7694600cb6c7c8edfdb0a2bbdd2fa50c95136814"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5412/magpie-cli-linux-arm64"
      sha256 "c76ee12e53e24380a028a799fc58c1f4b11154902b533a5cb58a3e42dea91d63"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5412/magpie-cli-linux-amd64"
      sha256 "0864627c475669950b536baada64b269d769b15d844ab0eba3b68d83df2031c7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
