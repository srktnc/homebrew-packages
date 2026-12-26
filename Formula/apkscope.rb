class Apkscope < Formula
  desc "Inspect Android APK size by entry"
  homepage "https://github.com/srktnc/apkscope"
  url "https://github.com/srktnc/apkscope/releases/download/v0.1.0/srktnc-apkscope.jar", using: :nounzip
  version "0.1.0"
  sha256 "c72a008f4519a8903d5b3d2539abd5791b8d820d259323945899a6a7bcefd6ee"
  license "MIT"

  depends_on "openjdk@17"

  def install
    libexec.install "srktnc-apkscope.jar"
    bin.write_jar_script libexec/"srktnc-apkscope.jar", "apkscope", java_version: "17"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/apkscope 2>&1", 2)
  end
end
