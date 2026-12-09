class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6001/magpie-cli-darwin-arm64"
      sha256 "881ccbfc272eb5aba75ed41bea7f8ab00229ddc677b93021ea96dd77cbb2378b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6001/magpie-cli-darwin-amd64"
      sha256 "f0ea811a95f3b1615b43a226d4141ac37577398723f7fa07b9181a93423b0c93"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6001/magpie-cli-linux-arm64"
      sha256 "dc15884ebc38126386878f237d1663b3bb00adcfb95c8d33fa775875db07c5d8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6001/magpie-cli-linux-amd64"
      sha256 "edde0afbb9761c7d60c64584578a414bffb904dbbf0cc9fe08ca74514e8d8ca6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
