class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6915/magpie-cli-darwin-arm64"
      sha256 "c6547bd5f03c3dd9324c0ecffa9b9b9551cc1f936944f8186209fb151e76fd6d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6915/magpie-cli-darwin-amd64"
      sha256 "fe89920d9a5f1d3e150770dd12506755577828cd1da8564b2918c46ba1dbc530"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6915/magpie-cli-linux-arm64"
      sha256 "cce96615da25dedbf601eadb64e8d1bfceca8cecb2930233f33684fd9ce1c971"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6915/magpie-cli-linux-amd64"
      sha256 "ec420752bb3397080a7ed3511cd7f0feb271849036cbdb312e217f745f1e98a7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
