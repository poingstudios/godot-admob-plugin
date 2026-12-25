# RequestConfiguration.TagForUnderAgeOfConsent

!!! warning "Deprecated"
    Use [`RequestConfiguration.AgeRestrictedTreatment`](RequestConfiguration.AgeRestrictedTreatment.md) instead.

Indicates whether ad requests should be treated as targeting users under the age of consent for GDPR compliance. Defined inside the [`RequestConfiguration`](../classes/RequestConfiguration.md) class.

## Values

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
