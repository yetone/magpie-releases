class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7310/magpie-cli-darwin-arm64"
      sha256 "f57e00869f8c21c2e293c1e0c7ad3fdd6a0e0b6f11914c820a7f1cb78bb04822"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7310/magpie-cli-darwin-amd64"
      sha256 "abc2fbc613e90a215b1204676edbe08cdfa7259b72fbc33a9263814c20c50b5c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7310/magpie-cli-linux-arm64"
      sha256 "7f144e44a3aabe01f618ab8a645d95e4e237fff83f6b90c498ad096efda0aa61"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7310/magpie-cli-linux-amd64"
      sha256 "dca0177521558994842be78b8f4e51ef5f55f1a779b0be93afc90aa5d0826f32"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
