class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6487/magpie-cli-darwin-arm64"
      sha256 "e6a835d67e4a2d2f714d4632da52ac47a5a1e548eca6be6150ce7f79a8d9494a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6487/magpie-cli-darwin-amd64"
      sha256 "d07ac288ed821bdcc5a16881f4b8e34c3b7baa8a17f59482835fbf8c77f2f14e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6487/magpie-cli-linux-arm64"
      sha256 "afbf9974129dcefe4091bdbfc3a22fab73d98b5752c2e4ea201962db9d4e2a53"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6487/magpie-cli-linux-amd64"
      sha256 "a934025f92bf6c05bb6134e7ce67477605b342652f8786ab0faf9e15879f498a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
