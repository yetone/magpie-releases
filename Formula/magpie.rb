class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8105/magpie-cli-darwin-arm64"
      sha256 "2a36d85cfc595ba47869ba6fe5acd864f450ac4ae60bfd0707b05357e2c7df19"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8105/magpie-cli-darwin-amd64"
      sha256 "37997631a2073943c677111d617d90ee063190ec6dffb5a2128e936bff3a2b55"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8105/magpie-cli-linux-arm64"
      sha256 "a33ad46cb29b62184bc955c82b537de88869f8e50f2f3ab2448684c09fe8c43b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8105/magpie-cli-linux-amd64"
      sha256 "87aa78c4cba21c727c779397aa350949c05730ddba45bbcfbde4881b141fa91d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
