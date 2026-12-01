class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5288/magpie-cli-darwin-arm64"
      sha256 "842c5ff7294269b5639d1f092c5258b006aa2dcf8cf5b6c6012ac47b3ce33c18"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5288/magpie-cli-darwin-amd64"
      sha256 "d955b8e19194374a2e8e5f16a6150c0fba5add5494bc957432eb3a40ce4dfb7d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5288/magpie-cli-linux-arm64"
      sha256 "19e6d0cd19f76e24f26dec7cde0488e6e13b28e64b71db66b4f297ba4684bf8f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5288/magpie-cli-linux-amd64"
      sha256 "a5fa79c7da2b00aa9f8fc479adb6fe718ea771f32a55219d49ad560f593dc3ec"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
