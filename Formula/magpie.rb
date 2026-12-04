class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5617/magpie-cli-darwin-arm64"
      sha256 "8ef2fc693cef215d7a783b45a0aca2891a0d9b3eeb5e8e75d7078b17d3cff749"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5617/magpie-cli-darwin-amd64"
      sha256 "3adbe245a16eac8600d47fcf5cb976d02ce93dabe4919719233371bf7b3b3645"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5617/magpie-cli-linux-arm64"
      sha256 "9d9107941a6cbb1a77aba593c2655cc1b1fb0f0b9ba9c575f6cbb345ac0d232f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5617/magpie-cli-linux-amd64"
      sha256 "fabe74b2ef3961f25620ab5a143247ba465c066317aa6a06792d7e1ee6922f9b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
