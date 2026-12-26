class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7731/magpie-cli-darwin-arm64"
      sha256 "30a2a1971428c2316f536ab613c8a7e1f2a57a7d84648f8b31fc2a308a97277c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7731/magpie-cli-darwin-amd64"
      sha256 "7d07a9037d17019a1efe34d76efd6d61d7e01430128ad6e73e24b8b949daa3a7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7731/magpie-cli-linux-arm64"
      sha256 "a4b7951ee6edbf53d6b1264530479a2ef6d553d293d9276053add0cd843c14bd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7731/magpie-cli-linux-amd64"
      sha256 "09ab73e8b3b2ccf0c6ed9815e93e99dd7e27571b06541489f1ecb154dbd69cbe"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
