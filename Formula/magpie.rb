class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7202/magpie-cli-darwin-arm64"
      sha256 "3f6124db02f19853ce8b3b408cf55d76456cba88e6f6c621b442b11c21c0aa42"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7202/magpie-cli-darwin-amd64"
      sha256 "739c705471fb61df95d6e6ff0a22aed2b66a55eb82be314bb6add3bb6c712e2e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7202/magpie-cli-linux-arm64"
      sha256 "0c186ee288172d11a4fda8088590986910f4c2870b23610e4b6af648c7080f66"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7202/magpie-cli-linux-amd64"
      sha256 "7fe0ff4523b174e1c1d826b0dda4be754bc6fafbeab84b3c1b747aa81259bc4a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
