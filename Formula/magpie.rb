class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8014/magpie-cli-darwin-arm64"
      sha256 "3d57419bde63d8480f7d5c34e2323507ec4dfa20961733682741bae3aece5e3e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8014/magpie-cli-darwin-amd64"
      sha256 "3be25cd7747df0f716c7baa10d7dcc8fe9fd345444e3e81da923fc1f91a4311d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8014/magpie-cli-linux-arm64"
      sha256 "04d4c129a801c3561d4cc62fe319fa1a8b25ba14f2f5d0976d7b987b54987325"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8014/magpie-cli-linux-amd64"
      sha256 "7e65a8d1c95c8c34549fdc97c74f4e6c8a16feaf02e09f1fc60c1af34e174457"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
