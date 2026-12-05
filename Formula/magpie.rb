class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5692/magpie-cli-darwin-arm64"
      sha256 "16953cb70de147bc2cd1efe085030fa049c536b8de0a20184dc64404660db5a5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5692/magpie-cli-darwin-amd64"
      sha256 "1e32d6d63b7b4c9e51d9a795c6fa1022003fd6051df2cbc5cd006747c7bcb6a0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5692/magpie-cli-linux-arm64"
      sha256 "9991820550d7144064c5fe0274ffb28449f0dc4d6a87fdc3c557b994735c59f7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5692/magpie-cli-linux-amd64"
      sha256 "e3c7e2bb8a6e00c546d6d0bee533b3ddf5a85db0f1ba4c848a52484f086562b7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
