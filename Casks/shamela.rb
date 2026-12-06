cask "shamela" do
  version "1448.11"
  sha256 "71fd7812e64f5eb7727d6717cc9826c5f46f619b7326929bfeb6721bbea15182"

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
