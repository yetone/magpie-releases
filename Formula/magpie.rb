class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6087/magpie-cli-darwin-arm64"
      sha256 "185910c7904a4003dd4f598a8fec6f6248622c6bbe2a7fc80a622a728f112b17"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6087/magpie-cli-darwin-amd64"
      sha256 "5fd4ddc4c0f8174037089731b7123903209008e476246bbc64b76d14d8c9515f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6087/magpie-cli-linux-arm64"
      sha256 "ef5136a86eb25faf7d3e5cdd75e39774e6e0f161f6b1af1990fd4d33b48883ed"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6087/magpie-cli-linux-amd64"
      sha256 "39e8ebf2f4bbdedf731948519c312246f28171d49f836f52fbad15fa5d93292b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
