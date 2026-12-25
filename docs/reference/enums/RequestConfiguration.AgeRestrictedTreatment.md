# RequestConfiguration.AgeRestrictedTreatment

Specifies the age-restricted treatment (Tag for Age Treatment / TFAT) to apply to ad requests. Replaces the deprecated [`TagForChildDirectedTreatment`](RequestConfiguration.TagForChildDirectedTreatment.md) and [`TagForUnderAgeOfConsent`](RequestConfiguration.TagForUnderAgeOfConsent.md) enums. Defined inside the [`RequestConfiguration`](../classes/RequestConfiguration.md) class.

## Values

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
