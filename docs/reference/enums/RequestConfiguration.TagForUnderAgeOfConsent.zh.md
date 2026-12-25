# RequestConfiguration.TagForUnderAgeOfConsent

!!! warning "已弃用"
    请改用 [`RequestConfiguration.AgeRestrictedTreatment`](RequestConfiguration.AgeRestrictedTreatment.md)。

指示广告请求是否应被视为面向未达到同意年龄的用户以符合 GDPR 规定。定义在 [`RequestConfiguration`](../classes/RequestConfiguration.md) 类内部。

## 值

=== "GDScript"
    ```gdscript
    # Access via RequestConfiguration.TagForUnderAgeOfConsent
    enum TagForUnderAgeOfConsent {
        UNSPECIFIED = -1,
        FALSE = 0,
        TRUE = 1
    }
    ```

=== "C#"
    ```csharp
    public enum TagForUnderAgeOfConsent
    {
        Unspecified = -1,
        False = 0,
        True = 1
    }
    ```
