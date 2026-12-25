# RequestConfiguration.TagForChildDirectedTreatment

!!! warning "Obsoleto"
    Use [`RequestConfiguration.AgeRestrictedTreatment`](RequestConfiguration.AgeRestrictedTreatment.md) no lugar.

Indica se as solicitações de anúncio devem ser tratadas como direcionadas a crianças para conformidade com a COPPA. Definido dentro da classe [`RequestConfiguration`](../classes/RequestConfiguration.md).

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
