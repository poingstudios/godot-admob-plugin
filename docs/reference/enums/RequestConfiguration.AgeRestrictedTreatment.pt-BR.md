# RequestConfiguration.AgeRestrictedTreatment

Especifica o tratamento de restrição de idade (Tag for Age Treatment / TFAT) a ser aplicado às solicitações de anúncios. Substitui os enums obsoletos [`TagForChildDirectedTreatment`](RequestConfiguration.TagForChildDirectedTreatment.md) e [`TagForUnderAgeOfConsent`](RequestConfiguration.TagForUnderAgeOfConsent.md). Definido dentro da classe [`RequestConfiguration`](../classes/RequestConfiguration.md).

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
