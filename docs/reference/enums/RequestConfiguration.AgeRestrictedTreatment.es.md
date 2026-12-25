# RequestConfiguration.AgeRestrictedTreatment

Especifica el tratamiento de restricción de edad (Tag for Age Treatment / TFAT) que se aplicará a las solicitudes de anuncios. Reemplaza las enumeraciones obsoletas [`TagForChildDirectedTreatment`](RequestConfiguration.TagForChildDirectedTreatment.md) y [`TagForUnderAgeOfConsent`](RequestConfiguration.TagForUnderAgeOfConsent.md). Definida dentro de la clase [`RequestConfiguration`](../classes/RequestConfiguration.md).

## Valores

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
