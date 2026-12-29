class Penstock < Formula
  desc "Check, lint, lay out, draw and deploy BPMN diagrams from the command line"
  homepage "https://getpenstock.com/"
  url "https://registry.npmjs.org/@kern0x1b/penstock-cli/-/penstock-cli-26.12.1.tgz"
  sha256 "c84d0927c634975f67a52f439407d4c00b1be3142714125ae2488f07065edc64"
  license :cannot_represent

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/penstock --version")
  end
end
