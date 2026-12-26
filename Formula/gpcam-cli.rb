class GpcamCli < Formula
  include Language::Python::Virtualenv

  desc "Unofficial tools for the GoPro cloud"
  homepage "https://github.com/genarocosta/gpcam-cli"
  url "https://github.com/genarocosta/gpcam-cli/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "5919f0036a2f479ec58bbeb0bd65eec88ca849f992944c2ea144c0971f1ef01a"
  license "BSD-3-Clause"

  depends_on "ffmpeg"
  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gpcam --version")
    assert_match "upload.concurrency = 3", shell_output("#{bin}/gpcam config")
  end
end
