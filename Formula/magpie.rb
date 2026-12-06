class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5849/magpie-cli-darwin-arm64"
      sha256 "293d636e3dcfd14d80f0c4c58ed273c56effeb1de90f4aa12d3cbffce4068aa0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5849/magpie-cli-darwin-amd64"
      sha256 "365bc3344f5eef957438b3842ba5c7d21120728fa11a216d083084881234f2f9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5849/magpie-cli-linux-arm64"
      sha256 "2065f009c970cf55151952795ca1effd565e6f29931eca5143e4744fa9aeab33"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5849/magpie-cli-linux-amd64"
      sha256 "512ac71d4203c965eff641b98543ac3ff079ee6ea4a57b1dd28b3e776c3d85cd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
