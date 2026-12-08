// 關卡 4：把 Supabase 專案的兩個值貼進下面的引號裡，存檔後重新整理留言板。
// 在 Supabase 後台的 Project Settings > API Keys（或專案首頁的 Connect）可以找到。
// 只能放 publishable key（舊專案叫 anon key）；secret key（舊專案叫 service_role key）絕對不能放進網頁。
window.BOARD_CONFIG = {
  url: "https://nqmshmiwfbmyiyglsfyl.supabase.co",  // Project URL，例如 https://abcdefghijkl.supabase.co
  key: "sb_publishable_sSH1dwhkpW17dcFfnk1avQ_FyCypRYj"   // publishable key，例如 sb_publishable_...（舊專案是 eyJ 開頭的 anon key）
};
