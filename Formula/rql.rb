# Rendered by RepoQL.Core's publish workflow (build/homebrew/render-formula.sh).
# Do not edit the rendered copy in the tap by hand — the next release overwrites it.
class Rql < Formula
  desc "Structural code index that gives coding agents extra senses"
  homepage "https://repoql.com"
  version "1.7.23"

  livecheck do
    # FormulaAudit/LivecheckUrlSymbol misfires here: it treats the first `url`
    # call in the body — this one — as the stable url and suggests `url :stable`
    # against itself. The real stable urls live in the on_* blocks below and are
    # versioned, so they cannot drive livecheck. Audit waives that one cop via
    # --except-cops (inline disables are rejected by `brew audit`).
    url "https://downloads.repoql.ai/latest/version.txt"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  on_macos do
    on_arm do
      url "https://downloads.repoql.ai/1.7.23/osx-arm64/rql-1.7.23-osx-arm64.tar.gz"
      sha256 "275c4e8db9ce5cf5400004b19471a5b06e77ff83048acc01d81cd3658ec91ada"
    end
    on_intel do
      url "https://downloads.repoql.ai/1.7.23/osx-x64/rql-1.7.23-osx-x64.tar.gz"
      sha256 "96f682c79d70e2629c5c5d7befa041d706eb8c41382037c0f3ce98b16c30afeb"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.repoql.ai/1.7.23/linux-arm64/rql-1.7.23-linux-arm64.tar.gz"
      sha256 "eca1c46d29346f97f31719aed7e187e3bacc49d55d54d0c311ffbbaed20e9a84"
    end
    on_intel do
      url "https://downloads.repoql.ai/1.7.23/linux-x64/rql-1.7.23-linux-x64.tar.gz"
      sha256 "63dc4940f1d49a5334eeebbe0fd771c48e8cec37523214bc8a12db2bfc35bfd3"
    end
  end

  def install
    bin.install "rql"
  end

  def caveats
    <<~EOS
      Run `rql install` to set up agent integrations.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rql --version")
  end
end
