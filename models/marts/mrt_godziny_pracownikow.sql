{{ config(materialized='table') }}

select
    p.Imie,
    p.Nazwisko,
    round(sum(t.godziny), 0) as suma_godzin
from {{ ref('tr_pracownicy') }} p
join {{ ref('trf_transakcje') }} t
    on cast(p.pracownik_id as string) = t.pracownik_id
group by
    p.Imie,
    p.Nazwisko
order by
    suma_godzin desc