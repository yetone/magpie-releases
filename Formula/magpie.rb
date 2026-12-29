class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7962/magpie-cli-darwin-arm64"
      sha256 "94f77258e06e05eacf8bd5d21c40979346ff570d71c9aae891b6cd3ff01fc799"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7962/magpie-cli-darwin-amd64"
      sha256 "5ae9fab8cef3c1a48617a3db38b9a1ad6bdc95108cbb2dbe02c1fbc40c8a1df5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7962/magpie-cli-linux-arm64"
      sha256 "a28622f0b2376436cf02cc780e01e735dc8f425f68bffbbd43bba6ca7b616a95"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7962/magpie-cli-linux-amd64"
      sha256 "235c02163cce5170bdabf89d74e845d9778b02b06775d6cca73f484594f1648f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
