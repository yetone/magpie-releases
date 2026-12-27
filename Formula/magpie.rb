class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7882/magpie-cli-darwin-arm64"
      sha256 "876961f2c2315679b26f1450cc0d741ca78ebe0784b6987320339664e0e3b43b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7882/magpie-cli-darwin-amd64"
      sha256 "228437d1cdd7f4188b0f90ab276200092013e5da1c6bd8d4938a0b2758c3afc4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7882/magpie-cli-linux-arm64"
      sha256 "585a2369e0db33d4d9d987c3a28e1cce3a4989ba695801778ce9168dab5e1ee0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7882/magpie-cli-linux-amd64"
      sha256 "04868ae36ca105682802f81476c4cb2312edbbd195f2819ea8c0d72e26633115"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
