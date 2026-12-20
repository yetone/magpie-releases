class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6973/magpie-cli-darwin-arm64"
      sha256 "46c7ab29398b026af51b6252db94e892333fa94516189e96a1924e13aeadde6a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6973/magpie-cli-darwin-amd64"
      sha256 "b16e576f5614c7593f2be69df8faf87ae75908eb89aeab30c8f2cc7e0210b7cf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6973/magpie-cli-linux-arm64"
      sha256 "23cc64860568a639eda964cbf951004ccaf1724d5bccde3f5d3606252de9905a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6973/magpie-cli-linux-amd64"
      sha256 "c6581c11f1bf9aa11169d7a1a63666118dae3eb64c1d33d5d9fb608cfc9090fb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
