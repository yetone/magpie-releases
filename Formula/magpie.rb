class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7669/magpie-cli-darwin-arm64"
      sha256 "960337ed7cd5bc52f6cc9a2a58c6a080790e344acd8b1a59b4ebe33715a57d02"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7669/magpie-cli-darwin-amd64"
      sha256 "20419b3d1c184dbe6e3ada7cf1e68d9da9c988a9f7de6d0812055f76caba4205"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7669/magpie-cli-linux-arm64"
      sha256 "94706a8be00c226d5dd970da961b9642ad31a0e68ebf33cf7f4a3cead573884d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7669/magpie-cli-linux-amd64"
      sha256 "a88cbfea6c1a30132913b92c433362c71bebed1089e6acdd9eeb9bafcd187a9d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
