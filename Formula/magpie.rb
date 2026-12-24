class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7542/magpie-cli-darwin-arm64"
      sha256 "3a170934016f3ae7b8f24e348cfb6752283647909e3e0fe6f3c1e395db30bd61"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7542/magpie-cli-darwin-amd64"
      sha256 "574e8c417cb79e98c9332c9901bf6a243888c105118f3fbdd801edb415490c68"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7542/magpie-cli-linux-arm64"
      sha256 "c92aab53dd31e03f6ffb37cc0ae32a9ed02fb2f462bd09a16fcae0799f89501d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7542/magpie-cli-linux-amd64"
      sha256 "9bc33ef4a36b489ab516f26740b7ed178f5f0f20ecb78149b51ebadcb3546687"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
