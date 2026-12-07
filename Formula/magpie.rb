class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5910/magpie-cli-darwin-arm64"
      sha256 "eddfe4fe5e31902a782c194d488b3ae159e8eb36a9d37b90a7733070039e87b3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5910/magpie-cli-darwin-amd64"
      sha256 "dc5c91818a15868a3eebfee40b28016f7828fa82e7909ab9d9bea4b5b6734dcd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5910/magpie-cli-linux-arm64"
      sha256 "a739cde04bafe647dd2504f2128781b5cfd131ce973f1f5ad5abe1d532b8e6d3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5910/magpie-cli-linux-amd64"
      sha256 "97dcf625af3085e115144e0641405674d545262a0b735774b1207d8a2df14e5a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
