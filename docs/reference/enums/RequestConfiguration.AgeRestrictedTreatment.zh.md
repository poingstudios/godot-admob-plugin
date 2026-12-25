# RequestConfiguration.AgeRestrictedTreatment

指定要应用于广告请求的年龄限制处理（Tag for Age Treatment / TFAT）。替代已弃用的 [`TagForChildDirectedTreatment`](RequestConfiguration.TagForChildDirectedTreatment.md) 和 [`TagForUnderAgeOfConsent`](RequestConfiguration.TagForUnderAgeOfConsent.md) 枚举。定义在 [`RequestConfiguration`](../classes/RequestConfiguration.md) 类内。

## 值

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
