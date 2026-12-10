class Penstock < Formula
  desc "Check, lint, lay out, draw and deploy BPMN diagrams from the command line"
  homepage "https://getpenstock.com/"
  url "https://registry.npmjs.org/@kern0x1b/penstock-cli/-/penstock-cli-26.12.0.tgz"
  sha256 "5996cb8f63803de0b269f873fc425f8b8a1df2c47fc9f88b8a702f66ee70c193"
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
