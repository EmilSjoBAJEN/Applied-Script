# Test och förklaring av Bash-skriptet

## Syfte

Syftet med detta Bash-skript är att automatiskt samla in grundläggande systeminformation från en Linux-dator. Skriptet kör flera olika Linux-kommandon och presenterar informationen direkt i terminalen på ett strukturerat och lättläst sätt.

Informationen som samlas in kan vara användbar vid felsökning, systemadministration och en grundläggande kontroll av en dators konfiguration. Genom att samla informationen på ett och samma ställe blir det enklare att få en överblick över systemets användare, operativsystem, processor, minne, lagringsutrymme och nätverksinställningar.

## Hur skriptet fungerar

När skriptet startas läser Linux in den första raden:

`#!/bin/bash`

Denna rad kallas för en shebang och talar om att skriptet ska köras med Bash. Därefter används `echo` för att skriva ut rubriker och skapa mellanrum i terminalen. Det gör resultatet mer organiserat och lättare att läsa.

### 1. Användarinformation

Kommandot `whoami` visar vilken användare som kör skriptet. Det kan exempelvis visa `root` eller `kali`, beroende på vilket konto som används.

Detta är användbart eftersom olika användare kan ha olika behörigheter i Linux. En användare med root-behörighet har exempelvis större kontroll över systemet än en vanlig användare.

### 2. Datornamn

Kommandot `hostname` visar datorns värdnamn. Det används för att identifiera datorn i ett nätverk och kan vara användbart när man arbetar med flera olika Linux-system.

### 3. Datum och tid

Kommandot `date` visar systemets aktuella datum och tid. Korrekt datum och tid är viktigt vid felsökning och när man analyserar loggar, eftersom händelser ofta registreras med tidsstämplar.

### 4. Nuvarande katalog

Kommandot `pwd` visar vilken katalog skriptet körs från. Detta gör det enklare att förstå var man befinner sig i Linux-filsystemet.

### 5. Linux-version och kärna

Kommandot `uname -r` visar vilken version av Linux-kärnan som används. Kärnan är den centrala delen av operativsystemet och ansvarar bland annat för kommunikationen mellan hårdvaran och programvaran.

Senare i skriptet används även `uname -a`, som visar mer detaljerad information om systemet, exempelvis kärnversion, datornamn och processorarkitektur.

Kommandot `cat /etc/os-release` visar information om vilken Linux-distribution som är installerad. I detta fall kan resultatet exempelvis visa att systemet använder Kali Linux.

### 6. Systemets drifttid

Kommandot `uptime` visar hur länge datorn har varit igång sedan senaste omstarten. Det visar även antal inloggade användare och systemets genomsnittliga belastning.

Det kan vara användbart för att upptäcka om en dator nyligen har startats om eller om systemet verkar vara hårt belastat.

### 7. Diskutrymme

Kommandot `df -h /` visar hur mycket lagringsutrymme som används och hur mycket som finns tillgängligt på filsystemet där rotkatalogen (`/`) ligger.

Flaggan `-h` betyder human-readable och gör att storlekar visas i ett mer lättläst format, exempelvis GB och MB i stället för enbart byte.

### 8. Arbetsminne

Kommandot `free -h` visar information om datorns RAM-minne och swap-utrymme.

Det gör det möjligt att se hur mycket minne som används och hur mycket som är tillgängligt. Om en dator har väldigt lite ledigt minne kan det påverka systemets prestanda.

### 9. Nätverksinformation

Kommandot `ip -brief addr` visar en kort sammanfattning av datorns nätverksgränssnitt och tilldelade IP-adresser.

Det kan exempelvis visa nätverksgränssnitt som `eth0` och `lo`. Informationen kan användas för att kontrollera om datorn har en nätverksanslutning och vilken IP-adress den använder.

### 10. Processorinformation

Kommandot `lscpu` visar information om processorn, exempelvis processorarkitektur, antal CPU-kärnor, trådar och processorinformation.

Eftersom skriptet körs i en virtuell maskin med VirtualBox kan informationen visa den virtuella processor som har tilldelats den virtuella datorn.

## Testning

För att testa skriptet körs det från terminalen med följande kommando:

`./script.sh`

Om skriptet inte har körbehörighet kan den först tilldelas med:

`chmod +x script.sh`

När skriptet körs ska det skriva ut flera informationssektioner i terminalen. Varje sektion innehåller resultatet från ett eller flera Linux-kommandon.

Testet anses fungera när skriptet kör igenom samtliga kommandon utan att avbrytas av fel och informationen presenteras i terminalen.

## Slutsats

Skriptet automatiserar insamlingen av grundläggande systeminformation från en Linux-dator. I stället för att skriva in varje kommando manuellt kan användaren starta ett enda Bash-skript och få en sammanställning av flera viktiga delar av systemet.

Projektet har gett praktisk erfarenhet av Bash-skriptning, Linux-kommandon, terminalhantering och automatisering.

Skriptet är framför allt ett verktyg för informationsinsamling och grundläggande felsökning. Det utför ännu ingen fullständig säkerhetsanalys och avgör inte automatiskt om systemet innehåller sårbarheter.
