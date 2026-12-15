class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6602/magpie-cli-darwin-arm64"
      sha256 "231dc978f9da68e73ca8bcf391647e43f6f285e21b65e0abf978e2eaf189e08c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6602/magpie-cli-darwin-amd64"
      sha256 "3a0a5c855b63ab0c3d22461b961b8ce9b6548898815ce3ef6efa29b4047fe826"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6602/magpie-cli-linux-arm64"
      sha256 "c915d7c1f67e45c6905fb7b30ce8621d5f4c893f80fc440833d662fd4e26a72c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6602/magpie-cli-linux-amd64"
      sha256 "b7f37015340f01dd19341308808be969ec4bac1b64b1f1cbb77827ec372d2e0b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
