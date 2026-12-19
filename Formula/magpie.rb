class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6743/magpie-cli-darwin-arm64"
      sha256 "e2f1f816329fd3ee0ab76917a8feef2c11bd7bd28616216e04dd52bec34f3d7c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6743/magpie-cli-darwin-amd64"
      sha256 "b76a760e81d61edbd0eab075e9c477f66a8fb92e82ab4788cce94ba67bd585cf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6743/magpie-cli-linux-arm64"
      sha256 "38850bfe6adfb245cd6f82983f9fd7d6ef78e36968a104f5042c0160b336b865"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6743/magpie-cli-linux-amd64"
      sha256 "9de34eafb373c452ac0fb97dc93722c4e3f3eaded73dfef33bda4de96ebf83b0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
