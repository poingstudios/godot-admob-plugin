# RequestConfiguration.TagForChildDirectedTreatment

!!! warning "非推奨"
    代わりに [`RequestConfiguration.AgeRestrictedTreatment`](RequestConfiguration.AgeRestrictedTreatment.md) を使用してください。

広告リクエストを COPPA 準拠のために子ども向けとして扱うかどうかを示します。[`RequestConfiguration`](../classes/RequestConfiguration.md) クラス内で定義されています。

## 値

=== "GDScript"
    ```gdscript
    # Access via RequestConfiguration.TagForChildDirectedTreatment
    enum TagForChildDirectedTreatment {
        UNSPECIFIED = -1,
        FALSE = 0,
        TRUE = 1
    }
    ```

=== "C#"
    ```csharp
    public enum TagForChildDirectedTreatment
    {
        Unspecified = -1,
        False = 0,
        True = 1
    }
    ```
