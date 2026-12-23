class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7136/magpie-cli-darwin-arm64"
      sha256 "2adfc015b03c2b76eb9006a829f863f41db2926928cdef814e0806394c9a076e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7136/magpie-cli-darwin-amd64"
      sha256 "0e035616d6fcc7705599b99a6e66ef415f3d87f23cae90a8cd884e9d063cad0d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7136/magpie-cli-linux-arm64"
      sha256 "193f4d674bfffd04adf994f7c84e059b5caf5e6df70b1c4e4aedb2f6bf99a4dc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7136/magpie-cli-linux-amd64"
      sha256 "96c1df3f25b4cc818572af469ec61fdd99876d8ee9898117aa6052df80743b9a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
