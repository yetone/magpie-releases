class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7280/magpie-cli-darwin-arm64"
      sha256 "53844aea9c17e90a52cd4630f2bfa2694fca53f4c36d9771f7df6bf2b4cc46b6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7280/magpie-cli-darwin-amd64"
      sha256 "3ef40ea1f73fe8345d571fa2544106024034bdc396792f40b2bda744fe1b88ef"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7280/magpie-cli-linux-arm64"
      sha256 "6f3a58eaa7d1e89317b183fd8d7d218015a7baddf79cc4f5acd61efbef486d10"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7280/magpie-cli-linux-amd64"
      sha256 "e319715554a511f706ac096293fb53e52e7191436531e3299ef38b6c2fb067f5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
