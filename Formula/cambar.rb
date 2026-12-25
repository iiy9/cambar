class Cambar < Formula
  desc "Quick camera preview in the menu bar"
  homepage "https://github.com/iiy9/cambar"
  url "https://github.com/iiy9/cambar/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "ddb92330da51201b5d7a89d2a665d5b794cda01cf1e5ee67b8d56f957fccb05d"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  def install
    system "./build.sh"
    prefix.install "build/Cambar.app"
    inreplace "cambar", "@APP@", opt_prefix/"Cambar.app"
    bin.install "cambar"
  end

  def caveats
    <<~EOS
      To put Cambar in /Applications and open it, run:
        cambar
      Run it again after each upgrade.
    EOS
  end

  test do
    assert_match "Usage", shell_output("#{bin}/cambar help 2>&1", 1)
  end
end
