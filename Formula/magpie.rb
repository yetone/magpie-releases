class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7107/magpie-cli-darwin-arm64"
      sha256 "4221c0ed6639091004e4e82d68d4d2211081da89ec5462433ddc60faa90a0fb6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7107/magpie-cli-darwin-amd64"
      sha256 "f1801a25b2c65063887276f42eacf1a0fbbdff5143d7192d509225ec4ec1abf9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7107/magpie-cli-linux-arm64"
      sha256 "4925936e8318d0658ae39c5e07ee732da0292b1967d71de603118baaddf821e6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7107/magpie-cli-linux-amd64"
      sha256 "36b91e265deb65f2c1051c050b6ac789dfa4f104a4ad3eec5bf85226da7df7d5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
