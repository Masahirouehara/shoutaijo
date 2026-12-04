# 結婚式の招待状アプリ

結婚式の「招待状〜当日」をもっとラクにするアプリ。QRコード＋招待コードで出欠返信、席次・お知らせ・二次会・写真共有までスマホで完結します。サービスはすべて無料です。

- データは Firebase Firestore、写真は Firebase Storage に保存
- ゲストは招待URL（`?join=招待コード`）から専用画面で出欠を回答できます
- 主催者は Firebase Authentication（メールアドレス＋パスワード）でログインして管理します（ゲストはログイン不要）
- データは公開情報（`weddings`）・ゲストの回答（`weddings/{id}/rsvps`）・主催者専用情報（`weddingPrivate`）に分離し、`firestore.rules` / `storage.rules` でアクセスを制御しています
