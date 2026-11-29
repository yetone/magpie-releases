class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5122/magpie-cli-darwin-arm64"
      sha256 "b8c72cf058bea221e99140921da6e07c498f051ac2a3808678eb77bed874503b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5122/magpie-cli-darwin-amd64"
      sha256 "62d6d894ea3f81dfb7ab1ea1fabe20258463c1880a7b3b515b6e781aa582e647"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5122/magpie-cli-linux-arm64"
      sha256 "18990e6e54e2b82fce272b00d72af6415e3d9d792681e9039cae6f358c05e891"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5122/magpie-cli-linux-amd64"
      sha256 "4dcf7f121b7a8abd6567a0c67e14b894cc168ccc73dddb3a77a87b06c84c53b0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
