class Auroranet < Formula
  desc "AuroraNet client"
  homepage "https://aurora-net.org/"
  version "0.72.6"
  license "Apache-2.0"

  on_linux do
    on_intel do
      url "https://github.com/haxygame-coding/AuroraNet/releases/download/v0.72.6/auroranet_0.72.6_linux_amd64.tar.gz"
      sha256 "1831b6095a6bcfcd5553a823b0bdc24e6d78b7a661c7c347e11cd290b297f857"
    end
  end

  def install
    bin.install "auroranet"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/auroranet version")
  end
end
