cask "shamela" do
  version "1448.8"
  sha256 "accf35c0649b693e2f908cb19f6af379d368cd288f23081a79cda2e5445ca09d"

  url "https://dev.shamela.ws/downloads/shamela-mac-#{version}.dmg",
      referer:    "https://shamela.ws/page/download",
      user_agent: :fake
  name "المكتبة الشاملة"
  desc "Searchable library of Islamic books and research"
  homepage "https://shamela.ws/"

  livecheck do
    url "https://shamela.ws/page/download", user_agent: :fake
    regex(/href=.*?shamela[._-]mac[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on :macos

  app "المكتبة الشاملة.app"

  zap :not_required
end
