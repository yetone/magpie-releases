class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6717/magpie-cli-darwin-arm64"
      sha256 "bb3c2155e27ea21fdf95ab718daf28589a9b8998767ebecc46d098ce9ba4e009"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6717/magpie-cli-darwin-amd64"
      sha256 "a328c288a6e7434abe21b0a030bb746ad64f27d319ceea78022b5b6accbd2cf2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6717/magpie-cli-linux-arm64"
      sha256 "ba0169aeeb05361d5a9b38b8e06b19fc892f6228dad19d9f111c12888efdfa4d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6717/magpie-cli-linux-amd64"
      sha256 "4b4579dffdd29b8e6e7e2e6b587049d216bc616552378ab95865cf906aa9f43d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
