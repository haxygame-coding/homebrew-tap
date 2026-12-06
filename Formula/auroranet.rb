class Auroranet < Formula
  desc "AuroraNet client"
  homepage "https://aurora-net.org/"
  version "0.72.7"
  license "Apache-2.0"

  on_linux do
    on_intel do
      url "https://github.com/haxygame-coding/AuroraNet/releases/download/v0.72.7/auroranet_0.72.7_linux_amd64.tar.gz"
      sha256 "6be4ff85467dca8287b4b4fb914751a99c36da224b14b18aff85d2aa6b8d5d21"
    end
  end

  def install
    bin.install "auroranet"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/auroranet version")
  end
end
