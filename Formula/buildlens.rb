class Buildlens < Formula
  desc "Compare Unity build sizes in a treemap"
  homepage "https://github.com/srktnc/buildlens"
  url "https://github.com/srktnc/buildlens/releases/download/v0.1.0/Srktnc.BuildLens.0.1.0.nupkg", using: :nounzip
  version "0.1.0"
  sha256 "98001c321674e94b22dab7063a5ce0ce1ac230d3d226e3823dbe760bf5571d0d"
  license "MIT"

  depends_on "dotnet@10"

  def install
    system "unzip", "-q", "Srktnc.BuildLens.0.1.0.nupkg", "tools/net10.0/any/*"
    libexec.install Dir["tools/net10.0/any/*"]
    (bin/"buildlens").write_env_script Formula["dotnet@10"].opt_bin/"dotnet", %("#{libexec}/BuildLens.dll"), {}
  end

  test do
    assert_match "buildlens", shell_output("#{bin}/buildlens 2>&1", 2)
  end
end
