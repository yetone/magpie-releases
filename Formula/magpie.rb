class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5583/magpie-cli-darwin-arm64"
      sha256 "60cebd29d9abc4cd1518c6ac354f0f5db5d7d33d034fde2d1e34d4bfd7b784cf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5583/magpie-cli-darwin-amd64"
      sha256 "8ab5e244a80265402b4cb2696e7144ee11006dde772219e853e7df2f7e6874df"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5583/magpie-cli-linux-arm64"
      sha256 "a85a69c5b92e87b9c06552f7820152602c58346bda498903e2e76619f34a0697"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5583/magpie-cli-linux-amd64"
      sha256 "8d47a1b15b5f1db67eee75660544a05fd686e3ad39a9e9ea4e3adf5c087fe1f1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
