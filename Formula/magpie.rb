class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7563/magpie-cli-darwin-arm64"
      sha256 "35d7828be3ac3250653fe3cce90492f7c335ddaeac445db8762450ae9ea075b4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7563/magpie-cli-darwin-amd64"
      sha256 "0ac9a2c79a2f2b1f174658edfcf082dd1e762f8d90e488dbf54b9abadfb06d99"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7563/magpie-cli-linux-arm64"
      sha256 "d8fc7cd49e5d446c417d8c936d7e26fcc1aef05512df55417404f49110745548"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7563/magpie-cli-linux-amd64"
      sha256 "a01f3b7eeba5f6a0593d6bdcac18234f729157de976f04a3f096e4aacbebe823"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
