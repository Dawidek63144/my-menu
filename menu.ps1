# Prosty przykład menu
$title = "Moje własne narzędzie"
$message = "Co chcesz zrobić?"

# Definiuj opcje, & wskazuje klawisz skrótu
$options = [System.Management.Automation.Host.ChoiceDescription[]]@(
    New-Object System.Management.Automation.Host.ChoiceDescription "&Opcja A", "Opis opcji A"
    New-Object System.Management.Automation.Host.ChoiceDescription "&Opcja B", "Opis opcji B"
    New-Object System.Management.Automation.Host.ChoiceDescription "&Wyjście", "Zakończ skrypt"
)

# Wyświetl menu i pobierz wybór użytkownika (0 to domyślny indeks)
$result = $host.UI.PromptForChoice($title, $message, $options, 0)

# Wykonaj odpowiednią akcję na podstawie wyboru
switch ($result) {
    0 { Write-Host "Wybrałeś opcję A" -ForegroundColor Green }
    1 { Write-Host "Wybrałeś opcję B" -ForegroundColor Green }
    2 { Write-Host "Do widzenia!"; exit }
}
