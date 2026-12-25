class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7648/magpie-cli-darwin-arm64"
      sha256 "50caf347d6804a86eabe3646cea91edcb1ac67362b09e9af29dfb4ad27183bcf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7648/magpie-cli-darwin-amd64"
      sha256 "e1425534068ba6a461ca80692f57ec09f4df105ff458f2b47f7f18e2fc8fc777"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7648/magpie-cli-linux-arm64"
      sha256 "aff47b6ec94b5604ddc7bbd1b67086cbfe07d0676af3906338b1bfeb48716002"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7648/magpie-cli-linux-amd64"
      sha256 "5d8b4efcdb4e128a08b145411f1e906487a8b3ef2b4ba3b9e6447e6b1014c830"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
