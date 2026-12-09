class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5996/magpie-cli-darwin-arm64"
      sha256 "2a72a356a1fd885662d28a2534be8c52fa06782fe57070d6fd59c10a0968e2d4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5996/magpie-cli-darwin-amd64"
      sha256 "6d4bf35d73f5e562f7fa543d001b9110acbc90a86f9572cfbabeacb32e7db509"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5996/magpie-cli-linux-arm64"
      sha256 "38caca3f27d7fb5e985609bcc2389a782fd063cdc81b40dfd6104d2c80f1073c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5996/magpie-cli-linux-amd64"
      sha256 "39019ddd729dbc8bbc3c1f2ccc645f9b8ab53e5de96135c9bc0f4e3a94b4dd27"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
