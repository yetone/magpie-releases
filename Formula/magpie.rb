class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5218/magpie-cli-darwin-arm64"
      sha256 "9f4068eae55b52557b599a7ae9ceee7e1c948d91843fd05b01405d8b7db1ef04"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5218/magpie-cli-darwin-amd64"
      sha256 "bfd6da2542b27633b6b4bfc48f8c230aec6ac10760d3fcbeef4e759b4dfa0383"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5218/magpie-cli-linux-arm64"
      sha256 "dc6df786a13ce56c7c510445e8534d43282067d804a5c6dab1ef2a4b7dd9ad9d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5218/magpie-cli-linux-amd64"
      sha256 "06dade9331ec95eb8df9f06e82ee376ab9bb8394889e02809296e6ab6dd46954"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
