class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5409/magpie-cli-darwin-arm64"
      sha256 "f64c8df6e6e1a1ddd01eadb95e104ddfef3c6e4174f7c955a642dfcd24f5fd8a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5409/magpie-cli-darwin-amd64"
      sha256 "4ff03196925d48595d746e9292878ea00aca29a3f878780fe6a5b4c847410bcc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5409/magpie-cli-linux-arm64"
      sha256 "c482aa02eb1c82c11338028d1bcf1b8803e73efdf26644bd52d09d27e50606a3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5409/magpie-cli-linux-amd64"
      sha256 "ed8549627e6d652ff37a93bda8677eba5259ce9a16d6d5fc7c85314d394619a2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
