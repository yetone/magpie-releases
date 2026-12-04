class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5594/magpie-cli-darwin-arm64"
      sha256 "20227b4178a9a86dc07ec6b08b4459eaeaeffec8bb050e5e0a633d95766da411"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5594/magpie-cli-darwin-amd64"
      sha256 "4db9033a681e6afe87c5fb850a1fa20b3d84688144b530c192e08e51c57ce73b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5594/magpie-cli-linux-arm64"
      sha256 "df1162770722a225678aef52019dfc5f07b2aee1a16944ab23dc8926fa9aa263"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5594/magpie-cli-linux-amd64"
      sha256 "723b4add8216236743c86d271388f217fe172085105c4f7da3e43a7cb48a0a1d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
