class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8248/magpie-cli-darwin-arm64"
      sha256 "ae2da041664e3e089388a8db7f09382cfbb60b7be558b36ae259c190e08f9a14"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8248/magpie-cli-darwin-amd64"
      sha256 "c1f1337c2bbe31f9296ce0236bec3d414916e5c00a92ed73c74bb2bfed13283b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8248/magpie-cli-linux-arm64"
      sha256 "a5a49b6c3da90f38bcbd8f264c80c383cbb04f01792bd050619dad6e38d0f6ef"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8248/magpie-cli-linux-amd64"
      sha256 "4e651069d16f87e37a2450df7f16157f943901a16379fa2aedf4b91eeb26dae6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
