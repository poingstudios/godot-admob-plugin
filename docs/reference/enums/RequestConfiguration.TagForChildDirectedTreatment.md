# RequestConfiguration.TagForChildDirectedTreatment

!!! warning "Deprecated"
    Use [`RequestConfiguration.AgeRestrictedTreatment`](RequestConfiguration.AgeRestrictedTreatment.md) instead.

Indicates whether ad requests should be treated as child-directed for COPPA compliance. Defined inside the [`RequestConfiguration`](../classes/RequestConfiguration.md) class.

## Values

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
