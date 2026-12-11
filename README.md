# アプリケーション開発 練習問題（基礎問題1〜8）

Ruby 3.4.7 / Rails 8.1.3 で作成した練習問題 8 アプリケーションのまとめリポジトリです。

## アプリ一覧

| No. | フォルダ名 | 内容 |
| --- | --- | --- |
| 基礎問題1 | `article_practice` | 投稿機能（`rails g model` / scaffold不使用、CRUD・フラッシュメッセージ） |
| 基礎問題2 | `people_list` | バリデーション実装（scaffold、通常バリデーション＋カスタムバリデーション） |
| 基礎問題3 | `bcrypt_practice` | `bcrypt`（`has_secure_password`）によるユーザ認証 |
| 基礎問題4 | `devise_practice` | `Devise` によるユーザ認証（`name` カラム追加） |
| 基礎問題5 | `sns_site` | 投稿型SNSサイト（`name` ログイン、マイページ編集、お気に入り機能） |
| 基礎問題6 | `photo_post` | 画像投稿アプリ（ActiveStorage、600x600 / 300x300、`NoImage.png`） |
| 基礎問題7 | `search_practice` | Gem（`ransack`）を使った投稿・ユーザ検索アプリ（`db/seeds.rb` 設定済） |
| 基礎問題8 | `no_gem_search_practice` | Gem を使わない料理・ジャンル検索アプリ（部分一致＋プルダウン） |

## 起動方法（各アプリ共通）

```bash
cd <アプリ名>
bundle install
bin/rails db:migrate
# 基礎問題7 (search_practice) のみシードデータを投入:
# bin/rails db:seed
bin/rails server
```