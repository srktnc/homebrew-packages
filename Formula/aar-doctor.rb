class AarDoctor < Formula
  desc "Find duplicate classes in AAR and JAR files"
  homepage "https://github.com/srktnc/aar-doctor"
  url "https://github.com/srktnc/aar-doctor/releases/download/v0.1.0/aar-doctor.jar", using: :nounzip
  version "0.1.0"
  sha256 "c19efaf27809f37c17c0cee9ed66d3cc3999f752a6e5ff6deabc8cbfc65fc820"
  license "MIT"

  depends_on "openjdk@17"

  def install
    libexec.install "aar-doctor.jar"
    bin.write_jar_script libexec/"aar-doctor.jar", "aar-doctor", java_version: "17"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/aar-doctor 2>&1", 2)
  end
end
