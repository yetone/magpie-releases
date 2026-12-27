class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7831/magpie-cli-darwin-arm64"
      sha256 "96a234a6674a94dc8942644af1a392e996d8798dfba673f3374045e09aef8c95"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7831/magpie-cli-darwin-amd64"
      sha256 "4c0f46d18452eadef5eab0906a16a46ce7106733554e3aad16bd7802642487aa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7831/magpie-cli-linux-arm64"
      sha256 "bb2376cfc974913593e0fa59b843aec4eeab53bef10f54091ae8b0d224563713"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7831/magpie-cli-linux-amd64"
      sha256 "202096c9b7dcaaea8d6e60314604b2a63a3b6a57b186ff398efc91921d722265"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
