# RequestConfiguration.TagForChildDirectedTreatment

!!! warning "已弃用"
    请改用 [`RequestConfiguration.AgeRestrictedTreatment`](RequestConfiguration.AgeRestrictedTreatment.md)。

指示广告请求是否应被视为面向儿童以符合 COPPA 规定。定义在 [`RequestConfiguration`](../classes/RequestConfiguration.md) 类内部。

## 值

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
