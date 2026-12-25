# RequestConfiguration.TagForChildDirectedTreatment

!!! warning "Obsoleto"
    Use [`RequestConfiguration.AgeRestrictedTreatment`](RequestConfiguration.AgeRestrictedTreatment.md) en su lugar.

Indica si las solicitudes de anuncios deben tratarse como dirigidas a niños para el cumplimiento de COPPA. Definido dentro de la clase [`RequestConfiguration`](../classes/RequestConfiguration.md).

## Valores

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
