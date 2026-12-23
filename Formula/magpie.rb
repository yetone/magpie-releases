class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7194/magpie-cli-darwin-arm64"
      sha256 "096614cb3bc2b05a8698c00ddefb2bb90f48ad1b92dac3e844fda8ff28a2cc93"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7194/magpie-cli-darwin-amd64"
      sha256 "120a442c9224ac42652ea2c4ab6afeb04bed8a060d4fd909c796432ed1319043"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7194/magpie-cli-linux-arm64"
      sha256 "e98e69a62577426508e7249dc6dfebb4b9562f533dae3774f4a41ab17526e785"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7194/magpie-cli-linux-amd64"
      sha256 "61b0c8966a98f5a8336020bf4dd52f83eb434f6472cb7f669279bf1c01993bad"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
