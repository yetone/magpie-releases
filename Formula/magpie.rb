class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7640/magpie-cli-darwin-arm64"
      sha256 "91b8a790cae4a2328be26e6851c24bffa7f06087c55874e9a69d50fb54cc557a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7640/magpie-cli-darwin-amd64"
      sha256 "c11625d8836cf2a4b20fd41b1455d4fe7698f9520978ef3b2418f9381f3c56a4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7640/magpie-cli-linux-arm64"
      sha256 "ba6cc69f521ef16900611e78a90f871611be291b2246f17790335fcb98ab9874"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7640/magpie-cli-linux-amd64"
      sha256 "91909191ada6bb6c64f8694390dbcb3387cd344b6fde736dcfa5d11c7629cc6d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
