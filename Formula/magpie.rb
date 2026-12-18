class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6652/magpie-cli-darwin-arm64"
      sha256 "49f1d8cfae2e82b767400c5f069ea1f4f234c9f3a991c692c2638fa22ea4c2f6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6652/magpie-cli-darwin-amd64"
      sha256 "6b20ef1ce65e11103eaacbcc918bf70e63662f0c081290ee24997333f79c0a33"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6652/magpie-cli-linux-arm64"
      sha256 "1f8c9c3ed6dc5be0f0d83ff59c3cdb6c9329bb3cd5cab12491c64947cc2aa058"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6652/magpie-cli-linux-amd64"
      sha256 "f5688512ef5d94dd4136a145b3aabc35c635d332b441e235277791250a0cd8e2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
