class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5202/magpie-cli-darwin-arm64"
      sha256 "8f9a9d61e5296404a0b2a0ceb7d79032b17217ad0bae2c8cd934a9d2e62a0bbd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5202/magpie-cli-darwin-amd64"
      sha256 "a7553af73c3240ae09da1c4c7e1649127d0d4b59fe1ee94f2a4dcad71d851c3a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5202/magpie-cli-linux-arm64"
      sha256 "c04754d9afe0a3792dcabadae699848e3d7450f6147d694bc6d23644aaca35f4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5202/magpie-cli-linux-amd64"
      sha256 "ae4f7cf46c3bb93eae72d6e45a42a8b235e8547d0af3e2f8f0dd5ebadd545a2c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
