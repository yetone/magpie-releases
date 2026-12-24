class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7383/magpie-cli-darwin-arm64"
      sha256 "f0eccb70760e93ba052893fd27027fe45ea053286f29005a6ee0a59ed43b6ff9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7383/magpie-cli-darwin-amd64"
      sha256 "3839072d92faac69247ec94e1199127b38494b644c2208c08c8bdc95e60c6b68"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7383/magpie-cli-linux-arm64"
      sha256 "df93824f49c4371d808a4bcb890e30fca2177001a00ce08cf149f0ac52b535ff"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7383/magpie-cli-linux-amd64"
      sha256 "c1366fe020ab10224c69d46ffe7adbe968585cdedb4d3567f8e7374828a8c75d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
