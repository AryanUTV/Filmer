# Filmer

SQL Server-projekt med filmer och deras skådespelare. Övning i många-till-många med en kopplingstabell.

## Tabeller

- **Filmer:** Id, Titel, Genre, Utgivningsår, Betyg
- **Skådespelare:** Id, Förnamn, Efternamn, Födelseår
- **Roller:** FilmId, SkådespelareId, Rollnamn

En film har många skådespelare, och en skådespelare kan vara med i många filmer. `Roller` är kopplingstabellen mellan dem.

## Köra projektet

Öppna `Filmer.sql` i SSMS och kör hela filen en gång.

## Exempelfråga

```sql
SELECT F.Titel, STRING_AGG(S.Förnamn + ' ' + S.Efternamn, ' | ') AS Skådespelare
FROM Filmer F
JOIN Roller R ON R.FilmId = F.Id
JOIN Skådespelare S ON S.Id = R.SkådespelareId
GROUP BY F.Titel
```
