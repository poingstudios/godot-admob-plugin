# RequestConfiguration.TagForUnderAgeOfConsent

!!! warning "Obsoleto"
    Use [`RequestConfiguration.AgeRestrictedTreatment`](RequestConfiguration.AgeRestrictedTreatment.md) en su lugar.

Indica si las solicitudes de anuncios deben tratarse como dirigidas a usuarios menores de edad para el cumplimiento del GDPR. Definido dentro de la clase [`RequestConfiguration`](../classes/RequestConfiguration.md).

## Valores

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
