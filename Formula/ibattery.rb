class Ibattery < Formula
  desc "CLI to check battery health of connected iPhone/iPad"
  homepage "https://github.com/gie3d/iBattery"
  url "https://github.com/gie3d/iBattery/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "c2fada394f8ff3a3aab0a3672b707afda867ded2b64f1f0e8735d15212f750d3"
  license "MIT"

  depends_on "libimobiledevice"
  depends_on :macos

  def install
    system "swift", "build", "-c", "release", "--disable-sandbox"
    bin.install ".build/release/iBattery" => "ibattery"
  end

  test do
    assert_match "No devices connected", shell_output("#{bin}/ibattery", 0)
  end
end
