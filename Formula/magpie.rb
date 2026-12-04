class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5687/magpie-cli-darwin-arm64"
      sha256 "fda8857bffd3afcc3528183ef60fefc87611930656f633f088826daeefef8840"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5687/magpie-cli-darwin-amd64"
      sha256 "1953704bfcb8f79e70ab9029009638b94b5e94e7f03f2b5c0fafbb2e7b43f85f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5687/magpie-cli-linux-arm64"
      sha256 "02c1e912c4c59f16b8e0a7a8d3e0fe7c4b3cefa067a17d44f318f4bdb95ca028"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5687/magpie-cli-linux-amd64"
      sha256 "7e8ed63ff3bce85d8685b0f3c131d747603d891ca3df93de86f1a42a53116265"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
