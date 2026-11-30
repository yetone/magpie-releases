class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5175/magpie-cli-darwin-arm64"
      sha256 "c745e0bf5d09c96fc5f5a826d90eec07f75be17c923e47a101d763679d746bde"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5175/magpie-cli-darwin-amd64"
      sha256 "22a20b221a6976cafe40fb3a8038e08afb0bc07ef02605e71037d18a45e4736b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5175/magpie-cli-linux-arm64"
      sha256 "f90137af4ca227a1965fb2c73483297352dcaf6304685c304d9fbebac34989a0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5175/magpie-cli-linux-amd64"
      sha256 "4cb56595bf54ec6b00097a79e5a17b62cc44ba7056dd15ad4ade39796e8657a5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
