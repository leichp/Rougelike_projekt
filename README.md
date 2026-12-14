# Roguelite

## Opis projektu

Roguelite to projekt dwuwymiarowej gry typu dungeon crawler z turowym systemem walki, tworzony w silniku Godot. Rozgrywka ma polegać na eksploracji losowo generowanych poziomów, walce z przeciwnikami, zdobywaniu przedmiotów oraz rozwijaniu postaci pomiędzy kolejnymi próbami ukończenia gry.

Jednym z głównych elementów gry jest system walki inspirowany *Fear & Hunger*, w którym gracz może atakować poszczególne części ciała przeciwnika. Wybór celu ma znaczenie taktyczne i pozwala osłabiać przeciwników na różne sposoby.

Projekt jest w trakcie rozwoju. Poniższe sekcje przedstawiają planowane funkcjonalności, a nie wyłącznie mechaniki już zaimplementowane.

## Zakres pierwszego prototypu

Pierwszy prototyp ma obejmować jeden poziom, kilka rodzajów pokoi, podstawowych przeciwników oraz walkę z bossem. Priorytetem jest implementacja generowania mapy, przemieszczania się pomiędzy pokojami i turowego systemu walki.

Planowany przebieg rozgrywki:

1. Wygenerowanie mapy poziomu i wyświetlenie dostępnych pokoi.
2. Wybór pokoju połączonego z aktualną lokalizacją gracza.
3. Rozpoczęcie walki lub innego wydarzenia zależnego od rodzaju pokoju.
4. Kontynuowanie eksploracji poziomu.
5. Pokonanie bossa i ukończenie prototypu.

## System walki

Walka odbywa się w systemie turowym. Gracz będzie miał do dyspozycji cztery podstawowe akcje:

| Akcja | Opis |
| --- | --- |
| Attack | Atak na wybraną część ciała przeciwnika. |
| Block | Zwiększenie szansy na unik, zmniejszenie otrzymywanych obrażeń oraz ochrona przed utratą części ciała. |
| Use Item | Użycie przedmiotu, np. mikstury leczniczej, bomby lub trucizny. |
| Flee | Próba ucieczki z walki. Nieudana próba powoduje utratę tury. |

Każda część ciała posiada własną pulę punktów życia (HP). Zniszczenie części ciała może również zmniejszyć główną pulę HP postaci. Szansa trafienia zależy od wykorzystywanej broni oraz wybranego celu.

### Części ciała przeciwnika

| Część ciała | Znaczenie w walce |
| --- | --- |
| Głowa | Trudny do trafienia cel, którego zniszczenie w większości przypadków prowadzi do natychmiastowego pokonania przeciwnika. |
| Tułów | Główna pula punktów życia przeciwnika i podstawowy cel zadawania obrażeń. |
| Nogi | Ich zniszczenie może zwiększyć szansę trafienia lub umożliwić skuteczniejszy atak na głowę. |
| Ręce / broń | Ich zniszczenie pozwala ograniczyć obrażenia zadawane przez przeciwnika, ale nie musi całkowicie pozbawiać go możliwości ataku. |
| Inne | Specjalne części ciała zależne od rodzaju przeciwnika. |

### Części ciała gracza

Gracz, podobnie jak przeciwnicy, będzie posiadać części ciała wpływające na jego możliwości bojowe.

| Część ciała | Skutek uszkodzenia lub utraty |
| --- | --- |
| Głowa | Niektórzy przeciwnicy będą mogli wykonać wcześniej sygnalizowany atak na głowę, potencjalnie kończący się natychmiastową śmiercią gracza. |
| Tułów | Odpowiada za główną pulę HP gracza. |
| Nogi | Zranienie zmniejsza szansę na unik i może uniemożliwić ucieczkę. |
| Lewa ręka | Trzyma pochodnię. Jej utrata zmniejsza szansę trafienia przeciwnika. |
| Prawa ręka | Trzyma broń. Jej utrata powoduje utratę aktualnej broni i ogranicza gracza do atakowania pochodnią. Po zdobyciu nowej broni możliwe będzie używanie jej w lewej ręce, kosztem obrażeń i celności. |

### Ucieczka z walki

Po udanej ucieczce gracz zostaje przeniesiony do losowego, połączonego i nieodwiedzonego pokoju. Jeżeli nie ma takiego pokoju, wybierany jest losowy połączony pokój, który został już odwiedzony.

Przeciwnik pozostaje w opuszczonym pokoju i zachowuje aktualny stan HP. Ponowne wejście do tego pokoju powoduje wznowienie walki.

## Mapa i generowanie poziomów

Mapa poziomu będzie generowana losowo i składać się z pokoi rozmieszczonych na kwadratowej siatce. Pokoje będą połączone ze sobą, tworząc główną ścieżkę prowadzącą do bossa lub wyjścia, dodatkowe odnogi oraz ślepe zaułki.

Gracz będzie mógł przemieszczać się pomiędzy połączonymi pokojami, również wracając do wcześniej odwiedzonych miejsc.

Planowane rodzaje pokoi:

- puste pokoje;
- pokoje z przeciwnikami;
- pokoje z przedmiotami i nagrodami;
- sklepy;
- pokoje ze wzmocnieniami;
- pokoje z NPC i specjalnymi wydarzeniami;
- pokoje z bossem.

## Elementy roguelite i progresja postaci

Planowany jest system trwałego rozwoju postaci pomiędzy kolejnymi próbami ukończenia gry. Gracz będzie mógł zdobywać dusze przeciwników i wydawać je na ulepszenia w drzewku umiejętności, takie jak zwiększenie maksymalnego HP, obrażeń lub ochrona przed utratą ręki.

Dodatkowa waluta będzie mogła służyć do zakupu lepszego wyposażenia i przedmiotów przed rozpoczęciem kolejnej rozgrywki.

## Opcjonalny system Insanity

Rozważana jest implementacja systemu poczytalności (Insanity), który stopniowo utrudniałby rozgrywkę poprzez nakładanie negatywnych efektów na gracza. Ignorowanie tego systemu mogłoby prowadzić nawet do śmierci postaci. Zranienia nóg mogłyby dodatkowo przyspieszać narastanie negatywnych efektów podczas eksploracji.

Mechanika ta nie stanowi priorytetu pierwszego prototypu.

## Dalszy rozwój projektu

Po ukończeniu podstawowych mechanik planowane lub rozważane są:

- dodatkowi przeciwnicy i wydarzenia;
- bardziej zaawansowane zachowania przeciwników i wybieranie celów ataku;
- różne klasy postaci;
- większa różnorodność broni, przedmiotów i wzmocnień;
- animacje, shadery oraz efekty dźwiękowe.

## Technologie

- **Silnik gry:** Godot Engine
- **Grafika:** 2D

## Wymagania techniczne

- Godot Engine 4.7.2
- GDScript
- GUT 9.7.1
- Windows 64-bit (platforma docelowa)

## Uruchamianie projektu

1. Otworzyć katalog `rougelite` w Godot Engine.
2. Uruchomić projekt klawiszem F5.

## Budowanie projektu

Z katalogu `rougelite`, po zainstalowaniu szablonów eksportu:

```bash
mkdir -p build
godot --headless --editor --import
godot --headless --export-release "Windows Desktop" build/Rougelite.exe
```

## Uruchamianie testów

Z katalogu `rougelite`, po zaimportowaniu projektu:

```bash
godot --headless -d -s addons/gut/gut_cmdln.gd -gdir=res://scripts/tests -ginclude_subdirs -gexit
```

## Uruchamianie gotowego wydania

Pobrać archiwum ZIP z zakładki Releases na GitHubie,
rozpakować wszystkie pliki i uruchomić Rougelite.exe.

## CI/CD

GitHub Actions automatycznie wykonuje testy i buduje
projekt po każdym pushu do gałęzi main.

Dodanie tagu w formacie vX.Y.Z powoduje również
automatyczne opublikowanie wydania gry.

## Diagram klas

```mermaid
classDiagram
    Character --> "0..*" BodyPart : zawiera

    class Character {
        +String character_name
        +int attack_damage
        +Array body_parts
        +add_body_part(part)
        +get_body_part(part_name)
        +take_damage(part_name, amount)
        +attack(target, part_name)
        +is_alive() bool
        +get_available_targets() Array
    }

    class BodyPart {
        +String part_name
        +int max_hp
        +int hp
        +bool is_vital
        +take_damage(amount)
        +heal(amount)
        +is_destroyed() bool
    }
```

