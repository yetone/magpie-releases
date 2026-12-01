class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5298/magpie-cli-darwin-arm64"
      sha256 "e24296add2e641bbbfe164c2cb1f8efc9dadbbcef33bd5ac3a5d5f6d304b03a0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5298/magpie-cli-darwin-amd64"
      sha256 "94aa30fa2032427211e89b6b282f33f081e005d52b9205382c2e2e314d0879c8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5298/magpie-cli-linux-arm64"
      sha256 "83cb283ba926f9b64709310f24f9222f84b466911cc1e1ff7037aaa1dfe4d026"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5298/magpie-cli-linux-amd64"
      sha256 "f8bcaf29ac198f2bef261df8c5e2e541e8aa45d218eeeae17bd46989cbb8128c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
