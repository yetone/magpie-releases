class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7263/magpie-cli-darwin-arm64"
      sha256 "09eb68505d19221c2002a94d88945811b546c623b22ecb9cc809297f1358cd0c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7263/magpie-cli-darwin-amd64"
      sha256 "daed9ce58ff194a13304a30595338e3237a170216e71a2666a12e2b2e043cd02"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7263/magpie-cli-linux-arm64"
      sha256 "c6820865bafb892053f567cc8b927af533d973ddb197cb432a3fcede42661252"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7263/magpie-cli-linux-amd64"
      sha256 "06cc030233bd02f0934a51639fcbc7686cb5c3019ad04b62a30d9c9f4307730e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
