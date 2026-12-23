class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7307/magpie-cli-darwin-arm64"
      sha256 "156da64526831904f065c207f734f7a3b197046e97db405ec74a3a8b3398a6c8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7307/magpie-cli-darwin-amd64"
      sha256 "d22390fdbf3897c9f90105de822d06f8dc50410f24be5b3e3762eaf6ea56e373"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7307/magpie-cli-linux-arm64"
      sha256 "3438bab33642efd0742c2c83ee3793b51b37282a6dd8fd1b3cdd4377f0a64977"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7307/magpie-cli-linux-amd64"
      sha256 "ffb57ff88812a11b38b64cdceb32d3bc436c8d7110b1f06b84a6e0e3303d90b8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
