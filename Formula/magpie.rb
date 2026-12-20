class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6965/magpie-cli-darwin-arm64"
      sha256 "89a9bf2f7a24e2966f0efb97c94bf3c13dc6806fa21cedb32b03f2deb83ce462"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6965/magpie-cli-darwin-amd64"
      sha256 "2fba3a551879bc5664ef3f693ff0b570ee652af195ad6b63fdf848b690b3eb9f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6965/magpie-cli-linux-arm64"
      sha256 "21d92174ad889d1953f853cb4410b045d6c5c621090c602d5d1af8510d8396a1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6965/magpie-cli-linux-amd64"
      sha256 "d4cf06cd21fdcc7a9f52af52e4961eac6c8d082d87db0a48246aa70fe40cdaee"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
