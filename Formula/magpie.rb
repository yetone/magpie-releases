class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7612/magpie-cli-darwin-arm64"
      sha256 "24f0bcff3fe91af6442ded20eec2a89a9b2018c1496703180c1a7f4d1a5c6e61"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7612/magpie-cli-darwin-amd64"
      sha256 "e0a37227f4fab43ba90f72ee96015b1e128282b00caf3f3e213fd60b38637555"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7612/magpie-cli-linux-arm64"
      sha256 "a5cf2ad3d6ba9c4f310c457f47591f44db2c4a5c919355ab1488dc08619d5b1a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7612/magpie-cli-linux-amd64"
      sha256 "331fde841c8eceb73db69f632811e784c1ce64411b8128f54e10f657a5040b46"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
