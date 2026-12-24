class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7379/magpie-cli-darwin-arm64"
      sha256 "1f8999410bc0915d2452b2aeca67221a0523b39c5c5907100f2021354720e118"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7379/magpie-cli-darwin-amd64"
      sha256 "e3ca007d72fd40e0f6efece5b76e24e3e010da3d3316c0ac3f9df2320b0f0450"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7379/magpie-cli-linux-arm64"
      sha256 "706cf6bca612f500011da9a5f1cf529edbd915acfb619323bc86d84598d24e7f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7379/magpie-cli-linux-amd64"
      sha256 "58d6815c0429d170a78eef4469c748e3c0e934494569a5f97d51e5ad4beb5f45"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
