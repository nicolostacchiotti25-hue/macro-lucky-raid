; AutoHotkey Script for Automating Lucky Raid Rooms in Pet Simulator 99

#Persistent
SetTitleMatchMode, 2

; Change this to the title of the game window
GameTitle := "Pet Simulator 99"

; Function to open all chests
OpenChests() {
    ; Here you would add the logic to automate opening chests.
    Click, [insert coordinates here]  ; Replace with actual chest locations
    Sleep, 1000  ; Wait 1 second between actions
}

; Loop to keep the script running
Loop {
    IfWinExist, %GameTitle% {
        ; Activate the game window
        WinActivate
        OpenChests()
    }
    Sleep, 5000  ; Wait 5 seconds before checking again
}