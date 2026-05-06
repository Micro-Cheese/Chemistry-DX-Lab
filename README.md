# chemistry_sql_study

化学材料の配合データを題材に、SQLで縦持ちデータを横持ち形式へ変換する練習用リポジトリです。

ポリマーの種類と含有量を `material_id` ごとに集計し、`CASE` 式、集約関数、`COALESCE` を使ったピボット表現を段階的に確認できます。

## フォルダ構成

```text
.
├── README.md
├── memo/
└── sql/
    ├── 01_create_table_basic.sql
    ├── 02_insert_sample_data_basic.sql
    ├── 03_pivot_composition_basic.sql
    ├── 04_add_column_compounding_temperature.sql
    ├── 05_insert_sample_data_with_temp.sql
    ├── 06_pivot_composition_with_temp.sql
    └── 07_pivot_composition_fill_zero.sql
```

## SQLファイルの内容

| ファイル | 内容 |
| --- | --- |
| `01_create_table_basic.sql` | 配合データ用のテーブル `polymer_compound_basic` を作成します。 |
| `02_insert_sample_data_basic.sql` | 材料ID、ポリマー種、含有量のサンプルデータを登録します。 |
| `03_pivot_composition_basic.sql` | `CASE` と `MAX` を使って、ポリマー種ごとの含有量を横持ちに変換します。 |
| `04_add_column_compounding_temperature.sql` | `compounding_temperature` カラムを追加します。 |
| `05_insert_sample_data_with_temp.sql` | 材料IDごとの混練温度データを更新します。 |
| `06_pivot_composition_with_temp.sql` | 含有量のピボット結果に混練温度を追加して表示します。 |
| `07_pivot_composition_fill_zero.sql` | 存在しないポリマー成分を `NULL` ではなく `0` として表示します。 |

## 実行順

SQLクライアントやDBツールで、以下の順番に実行します。

```text
sql/01_create_table_basic.sql
sql/02_insert_sample_data_basic.sql
sql/03_pivot_composition_basic.sql
sql/04_add_column_compounding_temperature.sql
sql/05_insert_sample_data_with_temp.sql
sql/06_pivot_composition_with_temp.sql
sql/07_pivot_composition_fill_zero.sql
```

`01_create_table_basic.sql` は既存テーブルを削除してから作成し直すため、最初からやり直したいときにも使えます。

## 学習ポイント

- 縦持ちデータと横持ちデータの違い
- `CASE WHEN` による条件付き集計
- `GROUP BY` による材料ID単位の集約
- `MAX` を使ったピボット形式の表現
- `COALESCE` による `NULL` の置き換え
- 配合データに温度などの追加情報を結合して扱う方法

## 想定するデータ例

元データは、次のような縦持ち形式です。

| material_id | polymer | content |
| --- | --- | ---: |
| M001 | PE | 40 |
| M001 | PP | 60 |
| M002 | PE | 90 |
| M002 | PA | 10 |

ピボット後は、次のような横持ち形式になります。

| material_id | PE | PP | PA | EVA |
| --- | ---: | ---: | ---: | ---: |
| M001 | 40 | 60 | 0 | 0 |
| M002 | 90 | 0 | 10 | 0 |

## メモ

`memo/` フォルダは、学習中のメモや補足資料を置くための場所です。

# Chemistry-DX-Lab

化学メーカーでの技術開発経験をもとに、

- SQL
- データベース
- 機械学習
- MLOps
- Power BI
- Streamlit
- 化学 × DX

などを学習・実践した内容をまとめるリポジトリです。

## Projects

### chemistry_sql_study
化学材料の組成データを題材に、
縦持ち・横持ち変換やCASE WHEN、GROUP BYを学ぶSQLサンプル。
