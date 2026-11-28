select
    p._id as pracownik_id,
    x.umiejetnosc,
    x.lata
from {{ source('raw_mongo', 'raw_pracownicy') }} p,

unnest([
    struct('Java' as umiejetnosc, p.Doswiadczenie.Java as lata),
    struct('Python' as umiejetnosc, p.Doswiadczenie.Python as lata),
    struct('MongoDB' as umiejetnosc, p.Doswiadczenie.MongoDB as lata),
    struct('Angular' as umiejetnosc, p.Doswiadczenie.Angular as lata),
    struct('Elixir' as umiejetnosc, p.Doswiadczenie.Elixir as lata),
    struct('Robot' as umiejetnosc, p.Doswiadczenie.Robot as lata),
    struct('Selenium' as umiejetnosc, p.Doswiadczenie.Selenium as lata),
    struct('SapERP' as umiejetnosc, p.Doswiadczenie.SapERP as lata),
    struct('C++' as umiejetnosc, p.Doswiadczenie.`C++` as lata),
    struct('C#' as umiejetnosc, p.Doswiadczenie.`C#` as lata)
]) x

where x.lata is not null