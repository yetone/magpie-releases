class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5436/magpie-cli-darwin-arm64"
      sha256 "a9fc164a1d3efa4626216134d0070b522c1d344a8ea65570c4daa4e479f7d24a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5436/magpie-cli-darwin-amd64"
      sha256 "6acf25f552e04a01ceb2317e463ddf5e747c90b44af0505236855986f7970539"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5436/magpie-cli-linux-arm64"
      sha256 "c6c84cf4f4235729da40c2060b24d49b4f39c54cb1dd392757aebb465133673b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5436/magpie-cli-linux-amd64"
      sha256 "2dc5e0d1da46ee04a24735c74176e63372504b24287cce67075fd192d86512f5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
