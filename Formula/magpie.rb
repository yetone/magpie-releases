class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7103/magpie-cli-darwin-arm64"
      sha256 "9aac8704ec4ff91f24ca5222d969580737d831e206077171f0db181a4af63bcf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7103/magpie-cli-darwin-amd64"
      sha256 "78dd288b459d819bc05aa6d33f9a1186d0beaff973ef9addc91c8cbe99821cd5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7103/magpie-cli-linux-arm64"
      sha256 "a5e7a70985939c87b01e194b89b6ba999e063602d0d3541ffaf9becbac176688"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7103/magpie-cli-linux-amd64"
      sha256 "2f03415163050d0140be9fa333c68766cf92652c714d6d94d970ed5b556b151b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
