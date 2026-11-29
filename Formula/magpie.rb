class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5123/magpie-cli-darwin-arm64"
      sha256 "eb45e27ed362c23ddf2de5a3e2502394698f3b4ffbe9b4d06b6a2cb433a52729"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5123/magpie-cli-darwin-amd64"
      sha256 "5242f46ab604ce222045c8c5227776fd141b865aba1195e69fdfc17c403254a1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5123/magpie-cli-linux-arm64"
      sha256 "df1fdf1fe6b164cfe92b199264f5c6f022003140fb3b915d9e25540b64229006"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5123/magpie-cli-linux-amd64"
      sha256 "15a9edad8082b60f1303df108d7bb03a3ae842b6ade9c7354ead8404388ed757"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
