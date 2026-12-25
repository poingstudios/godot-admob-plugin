# RequestConfiguration.AgeRestrictedTreatment

広告リクエストに適用する年齢制限処理（Tag for Age Treatment / TFAT）を指定します。非推奨の [`TagForChildDirectedTreatment`](RequestConfiguration.TagForChildDirectedTreatment.md) および [`TagForUnderAgeOfConsent`](RequestConfiguration.TagForUnderAgeOfConsent.md) 列挙型を置き換えます。[`RequestConfiguration`](../classes/RequestConfiguration.md) クラス内で定義されています。

## 値

=== "GDScript"
    ```gdscript
    # Access via RequestConfiguration.AgeRestrictedTreatment
    enum AgeRestrictedTreatment {
        UNSPECIFIED = 0,
        CHILD = 1,
        TEEN = 2
    }
    ```

=== "C#"
    ```csharp
    public enum AgeRestrictedTreatment
    {
        Unspecified = 0,
        Child = 1,
        Teen = 2
    }
    ```
