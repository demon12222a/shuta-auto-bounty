## Configuration (`getgenv().AB_Config`)

スクリプト実行前に `getgenv().AB_Config` を定義すると、各種動作やUIテーマをカスタマイズできます。指定しなかった項目はデフォルト値が使われます。

### 設定例

```lua
getgenv().AB_Config = {
    AutoJoinTeam = "Pirates",
    LevelTolerance = 0.25,
    ComboOrder = { "Fighting", "Fruit", "Gun", "Sword" },
    SkillKeys = {
        Fighting = { "Z", "X", "C" },
        Fruit    = { "Z", "X", "C", "V", "F" },
        Gun      = { "Z", "X" },
        Sword    = { "Z", "X" },
    },
    Theme = "dark",
    ChaseSpeed = 250,
    SkillInterval = 0.22,
    EquipWait = 0.30,
    SkillMaxRange = 300,
    AimPosUpdateRate = 0.03,
    TargetPriority = "Nearest",
    KillOnSightList = {},
    AntiAFK = true,
    AutoRejoin = true,
    DebugLog = false,
}

loadstring(...)()
```

---

### コンフィグ項目一覧

| キー | 型 | デフォルト値 | 説明 |
| :--- | :--- | :--- | :--- |
| `AutoJoinTeam` | `string` | `"Pirates"` | 参加するチーム（`"Pirates"` または `"Marines"`）。未参加時に自動で設定します |
| `LevelTolerance` | `number` | `0.25` | ターゲットと自分とのレベル差（レベル基準で ±25%） |
| `ComboOrder` | `table` | `{ "Fighting", "Fruit", "Gun", "Sword" }` | コンボで武器種を切り替える順番 |
| `SkillKeys` | `table` | 武器種ごとのキー配列 | 各武器種（`Fighting` / `Fruit` / `Gun` / `Sword`）で発動するスキルキー一覧 |
| `Theme` | `string` | `"dark"` | UIおよびロード画面のテーマ（`"dark"` または `"light"`） |
| `ChaseSpeed` | `number` | `250` | ターゲットへ接近する際の移動速度 |
| `SkillInterval` | `number` | `0.22` | コンボ内で各スキルキーを入力する間隔（秒） |
| `EquipWait` | `number` | `0.30` | 武器を切り替えたあと、スキル発動までに待つ時間（秒） |
| `SkillMaxRange` | `number` | `300` | スキルコンボを実行する最大距離（スタッド） |
| `AimPosUpdateRate` | `number` | `0.03` | 照準座標（`AimPos`）を更新する間隔（秒） |
| `TargetPriority` | `string` | `"Nearest"` | ターゲット選定の優先度基準（例: `"Nearest"` / `"Weakest"` / `"HighestLevel"` / `"HighestBounty"`） |
| `KillOnSightList` | `table` | `{}` | レベル制限や優先度に関わらず優先狙いするプレイヤー名のリスト |
| `AntiAFK` | `boolean` | `true` | 放置キック防止を有効にするかどうか |
| `AutoRejoin` | `boolean` | `true` | 切断・退出時に同一サーバーへ再参加を試みるかどうか |
| `DebugLog` | `boolean` | `false` | デバッグログを出力コンソールに表示するかどうか |

### ないぶでふぉるとち
`DefaultConfig` には上記に加えて、サーバーホップ閾値（`HopMinBounty` 等）・軌道移動（`OrbitSpeedPercent` / `CloseChaseRange` / `CloseChaseMultiplier`）・水面待機マージン（`WaterSurfaceMargin`）・V3能力発動距離（`V3ActivationRange`）などの内部パラメータも定義されています。必要に応じて `getgenv().AB_Config` 側から上書き可能
