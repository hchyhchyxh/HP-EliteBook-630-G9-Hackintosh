# HP EliteBook 630 G9 日本モデル向け Hackintosh

[简体中文](README.md) · [English](README.en.md) · **日本語**

この EFI は、Intel Core i5-1235U と 1920×1080 の内蔵ディスプレイを搭載した HP EliteBook 630 G9 の日本モデルで動作を確認しました。検証環境は macOS Tahoe 26.7.3（25G342）と OpenCore 1.0.8 です。P コア 2 基、E コア 8 基、論理 CPU 12 個を有効にしています。

## ダウンロードと起動

1. このリポジトリをダウンロードし、現在の EFI をバックアップしてから、`EFI` フォルダ全体を外付けドライブの EFI パーティションにコピーします。
2. [GenSMBIOS](https://github.com/corpnewt/GenSMBIOS) で、ご自身の `MacBookPro16,2` 用の識別情報を生成します。`EFI/OC/config.plist` の `PlatformInfo → Generic` にある `SystemSerialNumber`、`MLB`、`SystemUUID`、6 バイトの `ROM` に入力し、OpenCore 1.0.8 の `ocvalidate` で設定を確認します。
3. 外付けドライブから UEFI モードで起動します。内蔵ドライブへの導入前に、内蔵ディスプレイ、ネットワーク、スリープ、タッチパッドの動作を確認します。

公開版には、BOOT ローダー、OpenCore の設定、ACPI テーブル、ドライバー、kext が含まれます。機体固有の識別情報と Bluetooth コントローラーの状態データを取り除き、OpenCore 1.0.8 に同梱されるオープンソースの `OpenHfsPlus.efi` を使用しています。設定の検証は完了しています。ドライバーを差し替えた公開版の実機起動は未検証です。

## 修正内容と実機検証

| コンポーネント | 修正内容と検証結果 |
| --- | --- |
| 内蔵ディスプレイと HDMI | WhateverXe で Alder Lake-U の 8 ビット SDR RGB 出力、ディスプレイパイプのウォーターマーク、HDMI の SCDC ハンドシェイクを修正しました。HDMI 直結で 2560×1440 の 120 Hz と 144 Hz、ケーブルの抜き差し後の表示復帰を確認しました。 |
| スリープからの復帰 | Deep Idle からの復帰時にグラフィックスのコマンドバッファーを復元する処理を調整しました。内蔵ディスプレイでは AC 電源とバッテリーの両方で、HDMI 接続では AC 電源で 144 Hz での復帰を確認しました。 |
| CPU スケジューリングとターボ | IntelHybridCores はハイブリッド CPU 構成を維持します。AC 電源接続時は、macOS の XCPM が最大ターボを要求した際に、P コアがハードウェアで対応する HWP の性能値と性能優先設定を使用するよう補正します。全コアを有効にしたシングルスレッド診断では約 3.99 GHz、P コアの論理 CPU を 1 個だけ有効にした診断では 44 倍、約 4.40 GHz を記録しました。既定の EFI では論理 CPU 12 個がすべて有効です。 |
| Wi-Fi と Bluetooth | ForbiddenItlwm と BTLEAdvFixup を同梱しています。Wi-Fi の自動接続と AWDL の起動を確認しました。Apple デバイス間の AirDrop 転送は未検証です。ログイン時の任意の再接続スクリプトは [Sources/WiFiRecovery](Sources/WiFiRecovery) にあります。 |

`-hchwpboost` は AC 電源接続時のターボ補正を有効にし、`-hchwpdiag` は読み取り専用の診断を有効にします。補正の対象は、指定されたプロセッサーモデルの P コアで、対応するカーネル命令が見つかった場合に限られます。AC 電源が外れたことを検知すると、ドライバーが変更した要求のうち、引き続き管理下にあるものを元に戻します。この EFI は本体の既存の電力制限を使用します。

## ソースコード

- [WhateverXe](Sources/WhateverXe) には修正後の全ソースコードと上流のテストが含まれます。上流の基準コミットは `9092eb4`、本機で使用した版は `2724dcd` です。 [b00t0x/WhateverXe](https://github.com/b00t0x/WhateverXe)
- [IntelHybridCores](Sources/IntelHybridCores) には修正後の全ソースコードとビルドスクリプトが含まれます。上流の基準コミットは `42a6ab1`、本機で使用した版は `55f4198` です。 [rodgod-rr/IntelHybridCores](https://github.com/rodgod-rr/IntelHybridCores)
- [ACPI](Sources/ACPI) には、同梱 SSDT を逆コンパイルした ASL が含まれます。EFI には実機で検証済みの元の AML を使用しています。プラットフォーム固有の外部メソッドを参照する ASL を正確に再コンパイルするには、対応するファームウェアテーブルが必要な場合があります。
- 2 つのドライバーに対する計 14 件の修正コミットは、各ドライバーの元の順序で取り込み、作成者とコミットメッセージも引き継いでいます。ファイルパスと親コミットが変わっているため、このリポジトリでのコミットハッシュは異なります。

ビルド手順は各ドライバーの README を参照してください。EFI のサードパーティー製コンポーネントとライセンスは [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) に記載しています。
