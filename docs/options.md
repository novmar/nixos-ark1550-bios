## ark1550\.bios\.enable



Whether to enable ark-bios a /etc/ark-bios/nastaveni (zaloha a nastaveni BIOSu ARK-1550)\.



*Type:*
boolean



*Default:*

```nix
false
```



*Example:*

```nix
true
```



## ark1550\.bios\.clearPassword

Smazat heslo spravce i uzivatele (promenna AMITSESetup)\.



*Type:*
boolean



*Default:*

```nix
false
```



## ark1550\.bios\.lines



Vysledne zapisy pro biosset\.py (` Setup+0x19E=1 `, ` Password=clear `)\.



*Type:*
list of string *(read only)*



*Default:*

```nix
[ ]
```



## ark1550\.bios\.settings



Volby setupu BIOSu\. Klic je slug promptu, pri kolizi doplneny o menu,
pripadne o offset\. ` null ` = hodnotu v BIOSu nemenit\.



*Type:*
submodule



*Default:*

```nix
{ }
```



## ark1550\.bios\.settings\.enable-acpi-auto-configuration



**Enable ACPI Auto Configuration** (menu ACPI Settings), ` Setup+0x011 `, 1 B\.

BIOS sam sestavi nastaveni ACPI; pri zapnuti se rucni volby ACPI ignoruji\. (manual str\. 27)

Napoveda BIOSu: Enables or Disables BIOS ACPI Auto Configuration\.

Tovarni hodnota: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.enable-hibernation



**Enable Hibernation** (menu ACPI Settings), ` Setup+0x015 `, 1 B\.

Zda OS smi pouzit hibernaci (S4)\. Nekterym OS nemusi fungovat\. (manual str\. 27)

Napoveda BIOSu: Enables or Disables System ability to Hibernate (OS/S4 Sleep State)\. This option may be not effective with some OS\.

Tovarni hodnota: true\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.enable-nb-crid



**Enable NB CRID** (menu System Agent (SA) Configuration), ` Setup+0x314 `, 1 B\.

Napoveda BIOSu: Enable or disable NB CRID WorkAround\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.enable-peg



**Enable PEG** (menu NB PCIe Configuration), ` Setup+0x2C2 `, 1 B\.

Napoveda BIOSu: To enable or disable the PEG\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0
 - ` "Enabled" ` = 1
 - ` "Disabled" ` = 2



*Type:*
null or one of “Auto”, “Enabled”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.enable-usb-3-0-pins



**Enable USB 3\.0 pins** (menu USB Configuration), ` Setup+0x1CD `, 1 B\.

Napoveda BIOSu: Enable or disable xHCI SuperSpeed support\.

Tovarni hodnota: ` "Disable all Pins" `\.

Hodnoty:

 - ` "Select Per-Pin" ` = 0
 - ` "Disable all Pins" ` = 1
 - ` "Enable all Pins" ` = 2



*Type:*
null or one of “Select Per-Pin”, “Disable all Pins”, “Enable all Pins”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.package-c-state-demotion



**Package C state demotion** (menu CPU Configuration), ` Setup+0x05D `, 1 B\.

Napoveda BIOSu: Enable Package C state demotion\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.package-c-state-limit



**Package C State limit** (menu CPU Configuration), ` Setup+0x06B `, 1 B\.

Nejhlubsi povoleny usporny stav celeho pouzdra CPU\.

Napoveda BIOSu: Package C State limit

Tovarni hodnota: ` "AUTO" `\.

Hodnoty:

 - ` "C0/C1" ` = 0
 - ` "C2" ` = 1
 - ` "C3" ` = 2
 - ` "C6" ` = 3
 - ` "C7" ` = 4
 - ` "C7s" ` = 5
 - ` "AUTO" ` = 255: dle CPU



*Type:*
null or one of “C0/C1”, “C2”, “C3”, “C6”, “C7”, “C7s”, “AUTO”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.package-c-state-undemotion



**Package C state undemotion** (menu CPU Configuration), ` Setup+0x05E `, 1 B\.

Napoveda BIOSu: Enable Package C state undemotion

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.package-power-limit-lock



**Package power limit lock** (menu CPU Configuration), ` Setup+0x03C `, 1 B\.

Napoveda BIOSu: When enabled, PACKAGE_POWER_LIMIT MSR will be locked and a reset will be required to unlock the register\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\."1-core-ratio-limit"



**1-Core Ratio Limit** (menu CPU Configuration), ` Setup+0x03D `, 1 B\.

Napoveda BIOSu: This limit is for 1 core active\. 0 means using the factory-configured value\.

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\."10sec-power-button-ovr"



**10Sec Power Button OVR** (menu Platform Misc Configuration), ` Setup+0x423 `, 1 B\.

Napoveda BIOSu: Enable/Disable 10Sec Power Button Override feature\. When enabled, Power button must be pressed for 10 seconds to cause an unconditional S5 transition(Power Button Override)\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\."2-core-ratio-limit"



**2-Core Ratio Limit** (menu CPU Configuration), ` Setup+0x03E `, 1 B\.

Napoveda BIOSu: This limit is for 2 cores active\. 0 means using the factory-configured value\.

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\."3-core-ratio-limit"



**3-Core Ratio Limit** (menu CPU Configuration), ` Setup+0x03F `, 1 B\.

Napoveda BIOSu: This limit is for 3 cores active\.  0 means using the factory-configured value\.

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\."4-core-ratio-limit"



**4-Core Ratio Limit** (menu CPU Configuration), ` Setup+0x040 `, 1 B\.

Napoveda BIOSu: This limit is for 4 cores active\.  0 means using the factory-configured value\.

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ac-brick-capacity



**AC Brick Capacity** (menu PCH-IO Configuration), ` Setup+0x23B `, 1 B\.

Napoveda BIOSu: Specify the AC Brick capacity

Tovarni hodnota: ` "90W AC Brick" `\.

Hodnoty:

 - ` "90W AC Brick" ` = 1
 - ` "65W AC Brick" ` = 2
 - ` "75W AC Brick" ` = 3



*Type:*
null or one of “90W AC Brick”, “65W AC Brick”, “75W AC Brick”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.acitve-policy



**Acitve Policy** (menu Policy Configuration), ` Setup+0x463 `, 1 B\.

Napoveda BIOSu: Enable/Disable Active Policy\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.acpi-5-0-cppc-platform-sci



**ACPI 5\.0 CPPC Platform SCI** (menu Platform Misc Configuration), ` Setup+0x42D `, 1 B\.

Napoveda BIOSu: Enable ACPI 5\.0 platform generation of SCI on CPPC command completion\. When Enabled, Platform generates GPE/SCI\. When Disabled\. Platform does not generate GPE/SCI and OS polls for command completion\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.acpi-5-0-cppc-support



**ACPI 5\.0 CPPC Support** (menu Platform Misc Configuration), ` Setup+0x42C `, 1 B\.

Napoveda BIOSu: Enable ACPI 5\.0 Collaborative Control (CPPC) support\. When Enabled, Platform exposes CPPC interfaces to Operating System\. When Disabled, Platform exposes legacy (non-CPPC) proessor interfaces to Operating System\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.acpi-ctdp-bios



**ACPI CTDP BIOS** (menu CPU Configuration), ` Setup+0x064 `, 1 B\.

Napoveda BIOSu: Enable/Disable ACPI CTDP BIOS supoort

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.acpi-debug



**ACPI Debug** (menu Platform Misc Configuration), ` Setup+0x3FF `, 1 B\.

Napoveda BIOSu: Open a memory buffer for storing debug strings\.Use method ADBG to write strings to buffer\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.acpi-low-power-s0-idle



**ACPI Low Power S0 Idle** (menu ACPI Settings), ` Setup+0x018 `, 1 B\.

Hlasi OS podporu usporneho stavu S0 idle (connected standby)\. (manual str\. 27)

Napoveda BIOSu: Enable or Disable ACPI Low Power S0 Idle Support\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.acpi-sleep-state



**ACPI Sleep State** (menu ACPI Settings), ` Setup+0x012 `, 2 B\.

Jaky stav uspani BIOS nabidne OS pri pozadavku na suspend\. (manual str\. 27)

Napoveda BIOSu: Select ACPI sleep state the system will enter when the SUSPEND button is pressed\.

Tovarni hodnota: ` "S3 only(Suspend to RAM)" `\.

Hodnoty:

 - ` "Suspend Disabled" ` = 0: uspani nepovoleno
 - ` "S1 only(CPU Stop Clock)" ` = 1: jen S1, zastavi se hodiny CPU
 - ` "S3 only(Suspend to RAM)" ` = 2: jen S3, uspani do RAM
 - ` "Both S1 and S3 available for OS to choose from" ` = 3: OS si vybere S1 nebo S3



*Type:*
null or one of “Suspend Disabled”, “S1 only(CPU Stop Clock)”, “S3 only(Suspend to RAM)”, “Both S1 and S3 available for OS to choose from”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.acpi-t-state



**ACPI T State** (menu CPU Configuration), ` Setup+0x057 `, 1 B\.

Napoveda BIOSu: Enable/Disable ACPI T state support

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.activate-energy-ch0dimm0



**Activate Energy Ch0Dimm0** (menu Dram Power Meter), ` Setup+0x37B `, 1 B\.

Napoveda BIOSu: Activate Energy Contribution, range\[255;0]\.

Tovarni hodnota: ` 172 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.activate-energy-ch0dimm1



**Activate Energy Ch0Dimm1** (menu Dram Power Meter), ` Setup+0x37A `, 1 B\.

Napoveda BIOSu: Activate Energy Contribution, range\[255;0]\.

Tovarni hodnota: ` 172 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.activate-energy-ch1dimm0



**Activate Energy Ch1Dimm0** (menu Dram Power Meter), ` Setup+0x385 `, 1 B\.

Napoveda BIOSu: Activate Energy Contribution, range\[255;0]\.

Tovarni hodnota: ` 172 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.activate-energy-ch1dimm1



**Activate Energy Ch1Dimm1** (menu Dram Power Meter), ` Setup+0x384 `, 1 B\.

Napoveda BIOSu: Activate Energy Contribution, range\[255;0]\.

Tovarni hodnota: ` 172 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.activate-remote-assistance-process



**Activate Remote Assistance Process** (menu AMT Configuration), ` Setup+0x3DB `, 1 B\.

Spusti CIRA, tj\. pripojeni AMT ke vzdalene konzoli spravce\. (manual str\. 33)

Napoveda BIOSu: Trigger CIRA boot\.

Tovarni hodnota: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.active-memory-threshold



**Active Memory Threshold** (menu Intel® Rapid Start Technology), ` Setup+0x3BB `, 4 B\.

Napoveda BIOSu: Try to support RST when partition size > Active Page Threshold size in MB\. When setting to zero, it will be in AUTO mode and check if partition size is enough at S3 entry\.

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.active-page-threshold-support



**Active Page Threshold Support** (menu Intel® Rapid Start Technology), ` Setup+0x3BA `, 1 B\.

Napoveda BIOSu: Support RST with small partition\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.active-processor-cores



**Active Processor Cores** (menu CPU Configuration), ` Setup+0x036 `, 1 B\.

Pocet aktivnich jader CPU\. (manual str\. 30)

Napoveda BIOSu: Number of cores to enable in each processor package\.

Tovarni hodnota: ` "All" `\.

Hodnoty:

 - ` "All" ` = 0: vsechna jadra
 - ` "1" ` = 1
 - ` "2" ` = 2
 - ` "3" ` = 3



*Type:*
null or one of “All”, “1”, “2”, “3”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.active-thermal-trip-point-0x430



**Active Thermal Trip Point** (menu DPTF Configuration), ` Setup+0x430 `, 1 B\.

Napoveda BIOSu: This value controls the temperature of the ACPI Active Thermal Trip Point\.

Tovarni hodnota: ` "71 C" `\.

Hodnoty:

 - ` "15 C" ` = 15
 - ` "23 C" ` = 23
 - ` "31 C" ` = 31
 - ` "39 C" ` = 39
 - ` "47 C" ` = 47
 - ` "55 C" ` = 55
 - ` "63 C" ` = 63
 - ` "71 C" ` = 71
 - ` "79 C" ` = 79
 - ` "87 C" ` = 87
 - ` "95 C" ` = 95
 - ` "103 C" ` = 103
 - ` "111 C" ` = 111
 - ` "119 C" ` = 119
 - ` "Disabled" ` = 127



*Type:*
null or one of “15 C”, “23 C”, “31 C”, “39 C”, “47 C”, “55 C”, “63 C”, “71 C”, “79 C”, “87 C”, “95 C”, “103 C”, “111 C”, “119 C”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.active-thermal-trip-point-0x435



**Active Thermal Trip Point** (menu DPTF Configuration), ` Setup+0x435 `, 1 B\.

Napoveda BIOSu: This value controls the temperature of the ACPI Active Thermal Trip Point\.

Tovarni hodnota: ` "71 C" `\.

Hodnoty:

 - ` "15 C" ` = 15
 - ` "23 C" ` = 23
 - ` "31 C" ` = 31
 - ` "39 C" ` = 39
 - ` "47 C" ` = 47
 - ` "55 C" ` = 55
 - ` "63 C" ` = 63
 - ` "71 C" ` = 71
 - ` "79 C" ` = 79
 - ` "87 C" ` = 87
 - ` "95 C" ` = 95
 - ` "103 C" ` = 103
 - ` "111 C" ` = 111
 - ` "119 C" ` = 119
 - ` "Disabled" ` = 127



*Type:*
null or one of “15 C”, “23 C”, “31 C”, “39 C”, “47 C”, “55 C”, “63 C”, “71 C”, “79 C”, “87 C”, “95 C”, “103 C”, “111 C”, “119 C”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.active-thermal-trip-point-0x43a



**Active Thermal Trip Point** (menu DPTF Configuration), ` Setup+0x43A `, 1 B\.

Napoveda BIOSu: This value controls the temperature of the ACPI Active Thermal Trip Point\.

Tovarni hodnota: ` "63 C" `\.

Hodnoty:

 - ` "15 C" ` = 15
 - ` "23 C" ` = 23
 - ` "31 C" ` = 31
 - ` "39 C" ` = 39
 - ` "47 C" ` = 47
 - ` "55 C" ` = 55
 - ` "63 C" ` = 63
 - ` "71 C" ` = 71
 - ` "79 C" ` = 79
 - ` "87 C" ` = 87
 - ` "95 C" ` = 95
 - ` "103 C" ` = 103
 - ` "111 C" ` = 111
 - ` "119 C" ` = 119
 - ` "Disabled" ` = 127



*Type:*
null or one of “15 C”, “23 C”, “31 C”, “39 C”, “47 C”, “55 C”, “63 C”, “71 C”, “79 C”, “87 C”, “95 C”, “103 C”, “111 C”, “119 C”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.active-thermal-trip-point-0x43f



**Active Thermal Trip Point** (menu DPTF Configuration), ` Setup+0x43F `, 1 B\.

Napoveda BIOSu: This value controls the temperature of the ACPI Active Thermal Trip Point\.

Tovarni hodnota: ` "63 C" `\.

Hodnoty:

 - ` "15 C" ` = 15
 - ` "23 C" ` = 23
 - ` "31 C" ` = 31
 - ` "39 C" ` = 39
 - ` "47 C" ` = 47
 - ` "55 C" ` = 55
 - ` "63 C" ` = 63
 - ` "71 C" ` = 71
 - ` "79 C" ` = 79
 - ` "87 C" ` = 87
 - ` "95 C" ` = 95
 - ` "103 C" ` = 103
 - ` "111 C" ` = 111
 - ` "119 C" ` = 119
 - ` "Disabled" ` = 127



*Type:*
null or one of “15 C”, “23 C”, “31 C”, “39 C”, “47 C”, “55 C”, “63 C”, “71 C”, “79 C”, “87 C”, “95 C”, “103 C”, “111 C”, “119 C”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.active-thermal-trip-point-0x444



**Active Thermal Trip Point** (menu DPTF Configuration), ` Setup+0x444 `, 1 B\.

Napoveda BIOSu: This value controls the temperature of the ACPI Active Thermal Trip Point\.

Tovarni hodnota: ` "63 C" `\.

Hodnoty:

 - ` "15 C" ` = 15
 - ` "23 C" ` = 23
 - ` "31 C" ` = 31
 - ` "39 C" ` = 39
 - ` "47 C" ` = 47
 - ` "55 C" ` = 55
 - ` "63 C" ` = 63
 - ` "71 C" ` = 71
 - ` "79 C" ` = 79
 - ` "87 C" ` = 87
 - ` "95 C" ` = 95
 - ` "103 C" ` = 103
 - ` "111 C" ` = 111
 - ` "119 C" ` = 119
 - ` "Disabled" ` = 127



*Type:*
null or one of “15 C”, “23 C”, “31 C”, “39 C”, “47 C”, “55 C”, “63 C”, “71 C”, “79 C”, “87 C”, “95 C”, “103 C”, “111 C”, “119 C”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.active-thermal-trip-point-0x449



**Active Thermal Trip Point** (menu DPTF Configuration), ` Setup+0x449 `, 1 B\.

Napoveda BIOSu: This value controls the temperature of the ACPI Active Thermal Trip Point\.

Tovarni hodnota: ` "63 C" `\.

Hodnoty:

 - ` "15 C" ` = 15
 - ` "23 C" ` = 23
 - ` "31 C" ` = 31
 - ` "39 C" ` = 39
 - ` "47 C" ` = 47
 - ` "55 C" ` = 55
 - ` "63 C" ` = 63
 - ` "71 C" ` = 71
 - ` "79 C" ` = 79
 - ` "87 C" ` = 87
 - ` "95 C" ` = 95
 - ` "103 C" ` = 103
 - ` "111 C" ` = 111
 - ` "119 C" ` = 119
 - ` "Disabled" ` = 127



*Type:*
null or one of “15 C”, “23 C”, “31 C”, “39 C”, “47 C”, “55 C”, “63 C”, “71 C”, “79 C”, “87 C”, “95 C”, “103 C”, “111 C”, “119 C”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.active-thermal-trip-point-0x44e



**Active Thermal Trip Point** (menu DPTF Configuration), ` Setup+0x44E `, 1 B\.

Napoveda BIOSu: This value controls the temperature of the ACPI Active Thermal Trip Point\.

Tovarni hodnota: ` "63 C" `\.

Hodnoty:

 - ` "15 C" ` = 15
 - ` "23 C" ` = 23
 - ` "31 C" ` = 31
 - ` "39 C" ` = 39
 - ` "47 C" ` = 47
 - ` "55 C" ` = 55
 - ` "63 C" ` = 63
 - ` "71 C" ` = 71
 - ` "79 C" ` = 79
 - ` "87 C" ` = 87
 - ` "95 C" ` = 95
 - ` "103 C" ` = 103
 - ` "111 C" ` = 111
 - ` "119 C" ` = 119
 - ` "Disabled" ` = 127



*Type:*
null or one of “15 C”, “23 C”, “31 C”, “39 C”, “47 C”, “55 C”, “63 C”, “71 C”, “79 C”, “87 C”, “95 C”, “103 C”, “111 C”, “119 C”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.active-trip-point-0



**Active Trip Point 0** (menu Platform Thermal Configuration), ` Setup+0x221 `, 1 B\.

Napoveda BIOSu: This value controls the temperature of the ACPI Active Trip Point 0 - the point in which the OS will turn the processor fan on Active Trip Point 0 Fan Speed\.

Tovarni hodnota: ` "71 C" `\.

Hodnoty:

 - ` "15 C" ` = 15
 - ` "23 C" ` = 23
 - ` "31 C" ` = 31
 - ` "39 C" ` = 39
 - ` "47 C" ` = 47
 - ` "55 C" ` = 55
 - ` "63 C" ` = 63
 - ` "71 C" ` = 71
 - ` "79 C" ` = 79
 - ` "87 C" ` = 87
 - ` "95 C" ` = 95
 - ` "103 C" ` = 103
 - ` "111 C" ` = 111
 - ` "119 C" ` = 119
 - ` "Disabled" ` = 127



*Type:*
null or one of “15 C”, “23 C”, “31 C”, “39 C”, “47 C”, “55 C”, “63 C”, “71 C”, “79 C”, “87 C”, “95 C”, “103 C”, “111 C”, “119 C”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.active-trip-point-0-fan-speed



**Active Trip Point 0 Fan Speed** (menu Platform Thermal Configuration), ` Setup+0x222 `, 1 B\.

Napoveda BIOSu: Active Trip Point 0 Fan Speed in percentage\. Value must be betwen 0 (Fan off) - 100 (Max fan speed)\. This is the speed at which fan will run when Active Trip Point 0 is crossed\.

Tovarni hodnota: ` 100 `\.



*Type:*
null or integer between 0 and 100 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.active-trip-point-1



**Active Trip Point 1** (menu Platform Thermal Configuration), ` Setup+0x220 `, 1 B\.

Napoveda BIOSu: This value controls the temperature of the ACPI Active Trip Point 1 - the point in which the OS will turn the processor fan on Active Trip Point 1 Fan Speed\.

Tovarni hodnota: ` "55 C" `\.

Hodnoty:

 - ` "15 C" ` = 15
 - ` "23 C" ` = 23
 - ` "31 C" ` = 31
 - ` "39 C" ` = 39
 - ` "47 C" ` = 47
 - ` "55 C" ` = 55
 - ` "63 C" ` = 63
 - ` "71 C" ` = 71
 - ` "79 C" ` = 79
 - ` "87 C" ` = 87
 - ` "95 C" ` = 95
 - ` "103 C" ` = 103
 - ` "111 C" ` = 111
 - ` "119 C" ` = 119
 - ` "Disabled" ` = 127



*Type:*
null or one of “15 C”, “23 C”, “31 C”, “39 C”, “47 C”, “55 C”, “63 C”, “71 C”, “79 C”, “87 C”, “95 C”, “103 C”, “111 C”, “119 C”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.active-trip-point-1-fan-speed



**Active Trip Point 1 Fan Speed** (menu Platform Thermal Configuration), ` Setup+0x223 `, 1 B\.

Napoveda BIOSu: Active Trip Point 1 Fan Speed in percentage\. Value must be betwen 0 (Fan off) - 100 (Max fan speed)\. This value must be less than Active Trip Point 0 Fan speed\. This is the speed at which fan will run when Active Trip 1 is crossed\.

Tovarni hodnota: ` 75 `\.



*Type:*
null or integer between 0 and 100 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.adapter-input-current



**Adapter Input current** (menu PCH-IO Configuration), ` Setup+0x240 `, 2 B\.

Napoveda BIOSu: Max adapter input current in milli Amps\.

Tovarni hodnota: ` 4740 `\.



*Type:*
null or integer between 1 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.adjacent-cache-line-prefetch



**Adjacent Cache Line Prefetch** (menu CPU Configuration), ` Setup+0x046 `, 1 B\.

K pozadovanemu radku cache se prednacte i sousedni\. (manual str\. 30)

Napoveda BIOSu: Enable the Mid Level Cache (L2) prefetching of adjacent cache lines\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.adsp-delay



**ADSP Delay** (menu Platform Misc Configuration), ` Setup+0x409 `, 2 B\.

Napoveda BIOSu: Delay after applying power to ADSP device\.

Tovarni hodnota: ` 200 `\.



*Type:*
null or integer between 0 and 1000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.aggressive-lpm-support



**Aggressive LPM Support** (menu SATA Configuration), ` Setup+0x1D9 `, 1 B\.

Radic SATA smi uvadet linky do usporneho stavu (ALPM)\. (manual str\. 31)

Napoveda BIOSu: Enable PCH to aggressively enter link power state\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.alert-enable-lock



**Alert Enable Lock** (menu bez titulku), ` Setup+0x22E `, 1 B\.

Napoveda BIOSu: Lock all Alert Enable settings

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.allow-perst-gpio-usage



**Allow PERST\# GPIO Usage** (menu NB PCIe Configuration), ` Setup+0x30D `, 1 B\.

Napoveda BIOSu: Enable or disable GPIO-based resets to PEG endpoint(s) during margin search, if needed

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.alps-touchpad



**Alps Touchpad** (menu LPSS Configuration), ` Setup+0x256 `, 1 B\.

Napoveda BIOSu: Enables/Disables the Alps Touchpad

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.alternate-id



**Alternate ID** (menu SATA Configuration), ` Setup+0x21E `, 1 B\.

Napoveda BIOSu: Report alternate Device ID

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.always-re-search-gen3-eq-preset



**Always re-search Gen3 Eq Preset** (menu NB PCIe Configuration), ` Setup+0x2C8 `, 1 B\.

Napoveda BIOSu: Always re-search Gen3 Preset, even it has been done once\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ambient-device



**Ambient Device** (menu DPTF Configuration), ` Setup+0x43E `, 1 B\.

Napoveda BIOSu: Enable/Disable Ambient Thermal Device\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.amt-wait-timer



**Amt Wait Timer** (menu AMT Configuration), ` Setup+0x3D9 `, 2 B\.

Doba cekani pred dotazem na bootovaci volby AMT (ASF_GET_BOOT_OPTIONS)\. (manual str\. 33)

Napoveda BIOSu: Set timer to wait before sending ASF_GET_BOOT_OPTIONS\.

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.aperture-size



**Aperture Size** (menu Graphics Configuration), ` Setup+0x2B8 `, 1 B\.

Velikost okna grafiky v adresnim prostoru\. (manual str\. 41)

Napoveda BIOSu: Select the Aperture Size

Tovarni hodnota: ` "256MB" `\.

Hodnoty:

 - ` "128MB" ` = 1
 - ` "256MB" ` = 2
 - ` "512MB" ` = 3



*Type:*
null or one of “128MB”, “256MB”, “512MB”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.asf



**ASF** (menu AMT Configuration), ` Setup+0x3E0 `, 1 B\.

Podpora standardu ASF pro hlaseni udalosti vzdalene sprave\. (manual str\. 33)

Napoveda BIOSu: Enable/Disable Alert Specification Format\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.aspm-l0s-0x2bc



**ASPM L0s** (menu NB PCIe Configuration), ` Setup+0x2BC `, 1 B\.

Napoveda BIOSu: Enable PCIe ASPM L0s\.

Tovarni hodnota: ` "Both Root and Endpoint Ports" `\.

Hodnoty:

 - ` "Root Port Only" ` = 1
 - ` "Endpoint Port Only" ` = 2
 - ` "Both Root and Endpoint Ports" ` = 3



*Type:*
null or one of “Root Port Only”, “Endpoint Port Only”, “Both Root and Endpoint Ports”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.aspm-l0s-0x2bd



**ASPM L0s** (menu NB PCIe Configuration), ` Setup+0x2BD `, 1 B\.

Napoveda BIOSu: Enable PCIe ASPM L0s\.

Tovarni hodnota: ` "Both Root and Endpoint Ports" `\.

Hodnoty:

 - ` "Root Port Only" ` = 1
 - ` "Endpoint Port Only" ` = 2
 - ` "Both Root and Endpoint Ports" ` = 3



*Type:*
null or one of “Root Port Only”, “Endpoint Port Only”, “Both Root and Endpoint Ports”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.aspm-l0s-0x2be



**ASPM L0s** (menu NB PCIe Configuration), ` Setup+0x2BE `, 1 B\.

Napoveda BIOSu: Enable PCIe ASPM L0s\.

Tovarni hodnota: ` "Both Root and Endpoint Ports" `\.

Hodnoty:

 - ` "Root Port Only" ` = 1
 - ` "Endpoint Port Only" ` = 2
 - ` "Both Root and Endpoint Ports" ` = 3



*Type:*
null or one of “Root Port Only”, “Endpoint Port Only”, “Both Root and Endpoint Ports”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.aspm-support-pci-express-root-port-1



**ASPM Support** (menu PCI Express Root Port 1), ` Setup+0x0A4 `, 1 B\.

Uspora energie linky na korenovem portu PCIe 1\. (manual str\. 45)

Napoveda BIOSu: Set the ASPM Level: Force L0s - Force all links to L0s State : AUTO - BIOS auto configure : DISABLE - Disables ASPM

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Disabled" ` = 0: bez uspory
 - ` "L0s" ` = 1: jen L0s
 - ` "L1" ` = 2: jen L1
 - ` "L0sL1" ` = 3: L0s i L1
 - ` "Auto" ` = 4: dle zarizeni



*Type:*
null or one of “Disabled”, “L0s”, “L1”, “L0sL1”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.aspm-support-pci-express-root-port-2



**ASPM Support** (menu PCI Express Root Port 2), ` Setup+0x0A5 `, 1 B\.

Uspora energie linky na korenovem portu PCIe 2\. (manual str\. 45)

Napoveda BIOSu: Set the ASPM Level: Force L0s - Force all links to L0s State : AUTO - BIOS auto configure : DISABLE - Disables ASPM

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Disabled" ` = 0: bez uspory
 - ` "L0s" ` = 1: jen L0s
 - ` "L1" ` = 2: jen L1
 - ` "L0sL1" ` = 3: L0s i L1
 - ` "Auto" ` = 4: dle zarizeni



*Type:*
null or one of “Disabled”, “L0s”, “L1”, “L0sL1”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.aspm-support-pci-express-root-port-3



**ASPM Support** (menu PCI Express Root Port 3), ` Setup+0x0A6 `, 1 B\.

Uspora energie linky na korenovem portu PCIe 3\. (manual str\. 45)

Napoveda BIOSu: Set the ASPM Level: Force L0s - Force all links to L0s State : AUTO - BIOS auto configure : DISABLE - Disables ASPM

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Disabled" ` = 0: bez uspory
 - ` "L0s" ` = 1: jen L0s
 - ` "L1" ` = 2: jen L1
 - ` "L0sL1" ` = 3: L0s i L1
 - ` "Auto" ` = 4: dle zarizeni



*Type:*
null or one of “Disabled”, “L0s”, “L1”, “L0sL1”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.aspm-support-pci-express-root-port-4



**ASPM Support** (menu PCI Express Root Port 4), ` Setup+0x0A7 `, 1 B\.

Uspora energie linky na korenovem portu PCIe 4\. (manual str\. 45)

Napoveda BIOSu: Set the ASPM Level: Force L0s - Force all links to L0s State : AUTO - BIOS auto configure : DISABLE - Disables ASPM

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Disabled" ` = 0: bez uspory
 - ` "L0s" ` = 1: jen L0s
 - ` "L1" ` = 2: jen L1
 - ` "L0sL1" ` = 3: L0s i L1
 - ` "Auto" ` = 4: dle zarizeni



*Type:*
null or one of “Disabled”, “L0s”, “L1”, “L0sL1”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.aspm-support-pci-express-root-port-5



**ASPM Support** (menu PCI Express Root Port 5), ` Setup+0x0A8 `, 1 B\.

Uspora energie linky na korenovem portu PCIe 5\. (manual str\. 45)

Napoveda BIOSu: Set the ASPM Level: Force L0s - Force all links to L0s State : AUTO - BIOS auto configure : DISABLE - Disables ASPM

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Disabled" ` = 0: bez uspory
 - ` "L0s" ` = 1: jen L0s
 - ` "L1" ` = 2: jen L1
 - ` "L0sL1" ` = 3: L0s i L1
 - ` "Auto" ` = 4: dle zarizeni



*Type:*
null or one of “Disabled”, “L0s”, “L1”, “L0sL1”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.aspm-support-pci-express-root-port-6



**ASPM Support** (menu PCI Express Root Port 6), ` Setup+0x0A9 `, 1 B\.

Uspora energie linky na korenovem portu PCIe 6\. (manual str\. 45)

Napoveda BIOSu: Set the ASPM Level: Force L0s - Force all links to L0s State : AUTO - BIOS auto configure : DISABLE - Disables ASPM

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Disabled" ` = 0: bez uspory
 - ` "L0s" ` = 1: jen L0s
 - ` "L1" ` = 2: jen L1
 - ` "L0sL1" ` = 3: L0s i L1
 - ` "Auto" ` = 4: dle zarizeni



*Type:*
null or one of “Disabled”, “L0s”, “L1”, “L0sL1”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.aspm-support-pci-express-root-port-7



**ASPM Support** (menu PCI Express Root Port 7), ` Setup+0x0AA `, 1 B\.

Uspora energie linky na korenovem portu PCIe 7\. (manual str\. 45)

Napoveda BIOSu: Set the ASPM Level: Force L0s - Force all links to L0s State : AUTO - BIOS auto configure : DISABLE - Disables ASPM

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Disabled" ` = 0: bez uspory
 - ` "L0s" ` = 1: jen L0s
 - ` "L1" ` = 2: jen L1
 - ` "L0sL1" ` = 3: L0s i L1
 - ` "Auto" ` = 4: dle zarizeni



*Type:*
null or one of “Disabled”, “L0s”, “L1”, “L0sL1”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.aspm-support-pci-express-root-port-8



**ASPM Support** (menu PCI Express Root Port 8), ` Setup+0x0AB `, 1 B\.

Uspora energie linky na korenovem portu PCIe 8\. (manual str\. 45)

Napoveda BIOSu: Set the ASPM Level: Force L0s - Force all links to L0s State : AUTO - BIOS auto configure : DISABLE - Disables ASPM

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Disabled" ` = 0: bez uspory
 - ` "L0s" ` = 1: jen L0s
 - ` "L1" ` = 2: jen L1
 - ` "L0sL1" ` = 3: L0s i L1
 - ` "Auto" ` = 4: dle zarizeni



*Type:*
null or one of “Disabled”, “L0s”, “L1”, “L0sL1”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.aspm-support-pci-express-settings



**ASPM Support** (menu PCI Express Settings), ` Setup+0x00A `, 1 B\.

Uspora energie linky PCIe (Active State Power Management) pro zarizeni za porty\. (manual str\. 26)

Napoveda BIOSu: Set the ASPM Level: Force L0s - Force all links to L0s State : AUTO - BIOS auto configure : DISABLE - Disables ASPM

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: bez uspory
 - ` "Force L0s" ` = 1: vynutit stav L0s
 - ` "Auto" ` = 55: dle schopnosti linky



*Type:*
null or one of “Disabled”, “Force L0s”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.atmel-touchpanel



**Atmel TouchPanel** (menu LPSS Configuration), ` Setup+0x250 `, 1 B\.

Napoveda BIOSu: Enables/Disables the Atmel TouchPanel

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.audio-delay



**Audio Delay** (menu bez titulku), ` Setup+0x407 `, 2 B\.

Napoveda BIOSu: Delay after applying power to HD Audio(Realtek) codec device\.

Tovarni hodnota: ` 200 `\.



*Type:*
null or integer between 0 and 1000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.audio-dsp



**Audio DSP** (menu Audio DSP Configuration), ` Setup+0x29A `, 1 B\.

Napoveda BIOSu: Control of the Audio DSP device\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.audio-dsp-codec-select



**Audio DSP Codec Select** (menu Audio DSP Configuration), ` Setup+0x29C `, 1 B\.

Napoveda BIOSu: Select codec configuration\.

Tovarni hodnota: ` "Realtek" `\.

Hodnoty:

 - ` "Realtek" ` = 0
 - ` "Cirrus" ` = 1
 - ` "Idt" ` = 2



*Type:*
null or one of “Realtek”, “Cirrus”, “Idt”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.audio-dsp-d3-power-gating



**Audio DSP D3 Power Gating** (menu Audio DSP Configuration), ` Setup+0x29B `, 1 B\.

Napoveda BIOSu: Audio DSP D3 Power Gating in D3\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.audio-dsp-mode



**Audio DSP Mode** (menu Audio DSP Configuration), ` Setup+0x29E `, 1 B\.

Napoveda BIOSu: Audio DSP device will be exposed as ACPI or PCI device\.

Tovarni hodnota: ` "ACPI Mode" `\.

Hodnoty:

 - ` "PCI Mode" ` = 0
 - ` "ACPI Mode" ` = 1



*Type:*
null or one of “PCI Mode”, “ACPI Mode”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.auto-flow-control-serial-port-2-configuration



**Auto Flow Control** (menu Serial Port 2 Configuration), ` Setup+0x3F5 `, 1 B\.

Automaticke prepinani smeru vysilace u RS-485 na COM2\.

Napoveda BIOSu: Enable or Disable Auto Flow control

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.auto-flow-control-serial-port-3-configuration



**Auto Flow Control** (menu Serial Port 3 Configuration), ` Setup+0x3F6 `, 1 B\.

Automaticke prepinani smeru vysilace u RS-485 na COM3\.

Napoveda BIOSu: Enable or Disable Auto Flow control

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.automatic-thermal-reporting



**Automatic Thermal Reporting** (menu Platform Thermal Configuration), ` Setup+0x21F `, 1 B\.

Napoveda BIOSu: Configure _CRT, _PSV and _AC0 automatically based on values recommended in BWG’s Thermal Reporting for Thermal Management settings\. Set to Disabled for manual configuration\.

Tovarni hodnota: true\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.azalia-docking-support



**Azalia Docking Support** (menu PCH Azalia Configuration), ` Setup+0x08A `, 1 B\.

Podpora dokovaci stanice pro HD Audio\. (manual str\. 47)

Napoveda BIOSu: Enable or disable Azalia Docking Support of Audio Controller\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.azalia-pme



**Azalia PME** (menu PCH Azalia Configuration), ` Setup+0x08B `, 1 B\.

Zvukovy radic HD Audio smi budit system (PME)\. (manual str\. 47)

Napoveda BIOSu: Enable or disable Power Management capability of Audio Controller\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.backlight-control



**Backlight Control** (menu LCD Control), ` Setup+0x2AD `, 1 B\.

Napoveda BIOSu: Back Light Control Setting

Tovarni hodnota: ` "PWM Normal" `\.

Hodnoty:

 - ` "PWM Inverted" ` = 0
 - ` "GMBus Inverted" ` = 1
 - ` "PWM Normal" ` = 2
 - ` "GMBus Normal" ` = 3



*Type:*
null or one of “PWM Inverted”, “GMBus Inverted”, “PWM Normal”, “GMBus Normal”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.backlight-enable-polarity



**Backlight Enable Polarity** (menu Embeded Controller Configuration), ` Setup+0x3F3 `, 1 B\.

Zpusob rizeni podsviceni panelu\. (manual str\. 36)

Napoveda BIOSu: Switch Backlight Enable Polarity for PWM or DC mode

Tovarni hodnota: ` "DC mode" `\.

Hodnoty:

 - ` "PWM" ` = 0: pulzni sirkova modulace
 - ` "DC mode" ` = 1: stejnosmerne napeti



*Type:*
null or one of “PWM”, “DC mode”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.bdat-acpi-table-support



**BDAT ACPI Table Support** (menu System Agent (SA) Configuration), ` Setup+0x315 `, 1 B\.

Napoveda BIOSu: Enables support for the BDAT ACPI table\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.bia



**BIA** (menu LCD Control), ` Setup+0x2AE `, 1 B\.

Napoveda BIOSu: >>Auto: GMCH Use VBT Default;             >>Level n: Enabled with Selected Aggressiveness Level\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Level 1" ` = 1
 - ` "Level 2" ` = 2
 - ` "Level 3" ` = 3
 - ` "Level 4" ` = 4
 - ` "Level 5" ` = 5
 - ` "Auto" ` = 6



*Type:*
null or one of “Disabled”, “Level 1”, “Level 2”, “Level 3”, “Level 4”, “Level 5”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.bios-interface-lock



**BIOS Interface Lock** (menu BIOS Security Configuration), ` Setup+0x093 `, 1 B\.

Napoveda BIOSu: Enable or disable BIOS Interface lockdown\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.bios-lock



**BIOS Lock** (menu BIOS Security Configuration), ` Setup+0x091 `, 1 B\.

Napoveda BIOSu: Enable or disable BIOS lock enable (BLE) bit\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.bios-timer



**BIOS Timer** (menu AMT Configuration), ` Setup+0x3E4 `, 2 B\.

Limit watchdogu AMT pro beh BIOSu\. (manual str\. 34)

Napoveda BIOSu: Set BIOS watchdog timer\.

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.bist-enable



**BIST Enable** (menu AMI Graphic Output Protocol Policy), ` Setup+0x49E `, 1 B\.

Napoveda BIOSu: Starts or stops the BIST on the integrated display panel\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.bits-per-second-0x46f



**Bits per second** (menu bez titulku), ` Setup+0x46F `, 1 B\.

Rychlost serioveho portu konzole\.

Napoveda BIOSu: Selects serial port transmission speed\. The speed must be matched on the other side\. Long or noisy lines may require lower speeds\.

Tovarni hodnota: ` "115200" `\.

Hodnoty:

 - ` "9600" ` = 3
 - ` "19200" ` = 4
 - ` "38400" ` = 5
 - ` "57600" ` = 6
 - ` "115200" ` = 7



*Type:*
null or one of “9600”, “19200”, “38400”, “57600”, “115200”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.bits-per-second-com0



**Bits per second** (menu COM0), ` Setup+0x46E `, 1 B\.

Rychlost serioveho portu konzole\.

Napoveda BIOSu: Selects serial port transmission speed\. The speed must be matched on the other side\. Long or noisy lines may require lower speeds\.

Tovarni hodnota: ` "115200" `\.

Hodnoty:

 - ` "9600" ` = 3
 - ` "19200" ` = 4
 - ` "38400" ` = 5
 - ` "57600" ` = 6
 - ` "115200" ` = 7



*Type:*
null or one of “9600”, “19200”, “38400”, “57600”, “115200”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.bits-per-second-console-redirection-settings



**Bits per second** (menu Console Redirection Settings), ` Setup+0x48D `, 1 B\.

Rychlost serioveho portu konzole\.

Napoveda BIOSu: Selects serial port transmission speed\. The speed must be matched on the other side\. Long or noisy lines may require lower speeds\.

Tovarni hodnota: ` "115200" `\.

Hodnoty:

 - ` "9600" ` = 3
 - ` "19200" ` = 4
 - ` "57600" ` = 6
 - ` "115200" ` = 7



*Type:*
null or one of “9600”, “19200”, “57600”, “115200”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.bluetooth-support



**Bluetooth Support** (menu Audio DSP Configuration), ` Setup+0x29D `, 1 B\.

Napoveda BIOSu: Enables/Disables the Bluetooth Support

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.board-capability



**Board Capability** (menu PCH-IO Configuration), ` Setup+0x084 `, 1 B\.

Napoveda BIOSu: Board Capability - SUS_PWR_DN_ACK -> Send Disabled to PCH, DeepSx -> Show DeepSx Policies

Tovarni hodnota: ` "SUS_PWR_DN_ACK" `\.

Hodnoty:

 - ` "SUS_PWR_DN_ACK" ` = 0
 - ` "DeepSx" ` = 1



*Type:*
null or one of “SUS_PWR_DN_ACK”, “DeepSx”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.boot-option-d-bootorder-0x000



**Boot Option \#%d** (menu Boot), ` BootOrder+0x000 `, 2 B\.

Napoveda BIOSu: Sets the system boot order

Tovarni hodnota: ` 0 `\.

Hodnoty:

 - ` 0 ` () = 0
 - ` 1 ` () = 1



*Type:*
null or one of 0, 1



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.boot-option-d-legacydevorder-0x000



**Boot Option \#%d** (menu Boot), ` LegacyDevOrder+0x000 `, 2 B\.

Napoveda BIOSu: Sets the system boot order

Tovarni hodnota: ` 0 `\.

Hodnoty:

 - ` 0 ` () = 0
 - ` 1 ` () = 1



*Type:*
null or one of 0, 1



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.boot-option-filter



**Boot option filter** (menu CSM parameters), ` Setup+0x469 `, 1 B\.

Z jakych typu zarizeni lze startovat\.

Napoveda BIOSu: This option controls what devices system can boot to

Tovarni hodnota: ` "Legacy only" `\.

Hodnoty:

 - ` "UEFI and Legacy" ` = 0: oboji
 - ` "Legacy only" ` = 1: jen legacy
 - ` "UEFI only" ` = 2: jen UEFI



*Type:*
null or one of “UEFI and Legacy”, “Legacy only”, “UEFI only”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.boot-performance-mode



**Boot performance mode** (menu CPU Configuration), ` Setup+0x048 `, 1 B\.

Napoveda BIOSu: Select the performance state that the BIOS will set before OS handoff\.

Tovarni hodnota: ` "Turbo Performance" `\.

Hodnoty:

 - ` "Max Non-Turbo Performance" ` = 0
 - ` "Max Battery" ` = 1
 - ` "Turbo Performance" ` = 2



*Type:*
null or one of “Max Non-Turbo Performance”, “Max Battery”, “Turbo Performance”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.bootup-numlock-state



**Bootup NumLock State** (menu Boot), ` Setup+0x000 `, 1 B\.

Stav NumLocku po zapnuti\. (manual str\. 48)

Napoveda BIOSu: Select the keyboard NumLock state

Tovarni hodnota: ` "Off" `\.

Hodnoty:

 - ` "Off" ` = 0: vypnuto
 - ` "On" ` = 1: zapnuto



*Type:*
null or one of “Off”, “On”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.brightnesst-setting



**Brightnesst Setting** (menu AMI Graphic Output Protocol Policy), ` Setup+0x49A `, 4 B\.

Napoveda BIOSu: Set Gop Brightnesst value

Tovarni hodnota: ` 255 `\.



*Type:*
null or integer between 0 and 4294967295 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.btcg



**BTCG** (menu USB Configuration), ` Setup+0x1BD `, 1 B\.

Hradlovani hlavnich hodin (trunk clock gating) radice USB kvuli uspore\. (manual str\. 46)

Napoveda BIOSu: Enabling/disabling trunk clock gating\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.c-state-pre-wake



**C state Pre-Wake** (menu CPU Configuration), ` Setup+0x061 `, 1 B\.

Napoveda BIOSu: Enable or disable C state Pre-Wake feature

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.c1-state-auto-demotion



**C1 state auto demotion** (menu CPU Configuration), ` Setup+0x059 `, 1 B\.

Napoveda BIOSu: Processor will conditionally demote C3/C6/C7 requests to C1 based on uncore auto-demote information

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.c1-state-auto-undemotion



**C1 state auto undemotion** (menu CPU Configuration), ` Setup+0x05B `, 1 B\.

Napoveda BIOSu: Un-demotion from Demoted C1\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.c3-state-auto-demotion



**C3 state auto demotion** (menu CPU Configuration), ` Setup+0x05C `, 1 B\.

Napoveda BIOSu: Processor will conditionally demote C6/C7 requests to C3 based on uncore auto-demote information

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.c3-state-auto-undemotion



**C3 state auto undemotion** (menu CPU Configuration), ` Setup+0x05A `, 1 B\.

Napoveda BIOSu: Un-demotion from Demoted C1\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.c6-latency



**C6 Latency** (menu CPU Configuration), ` Setup+0x05F `, 1 B\.

Napoveda BIOSu: Configure Short/Long latency for C6

Tovarni hodnota: ` "Short" `\.

Hodnoty:

 - ` "Short" ` = 0
 - ` "Long" ` = 1



*Type:*
null or one of “Short”, “Long”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.c7-latency



**C7 Latency** (menu CPU Configuration), ` Setup+0x060 `, 1 B\.

Napoveda BIOSu: Configure Short/Long latency for C7

Tovarni hodnota: ` "Long" `\.

Hodnoty:

 - ` "Short" ` = 0
 - ` "Long" ` = 1



*Type:*
null or one of “Short”, “Long”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cer-pci-express-root-port-1

**CER** (menu PCI Express Root Port 1), ` Setup+0x0C4 `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Device Correctable Error Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cer-pci-express-root-port-2



**CER** (menu PCI Express Root Port 2), ` Setup+0x0C5 `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Device Correctable Error Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cer-pci-express-root-port-3



**CER** (menu PCI Express Root Port 3), ` Setup+0x0C6 `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Device Correctable Error Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cer-pci-express-root-port-4



**CER** (menu PCI Express Root Port 4), ` Setup+0x0C7 `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Device Correctable Error Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cer-pci-express-root-port-5



**CER** (menu PCI Express Root Port 5), ` Setup+0x0C8 `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Device Correctable Error Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cer-pci-express-root-port-6



**CER** (menu PCI Express Root Port 6), ` Setup+0x0C9 `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Device Correctable Error Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cer-pci-express-root-port-7



**CER** (menu PCI Express Root Port 7), ` Setup+0x0CA `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Device Correctable Error Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cer-pci-express-root-port-8



**CER** (menu PCI Express Root Port 8), ` Setup+0x0CB `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Device Correctable Error Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cfg-lock



**CFG lock** (menu CPU Configuration), ` Setup+0x06A `, 1 B\.

Napoveda BIOSu: Configure MSR 0xE2\[15], CFG lock bit\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ch-hash-interleaved-bit



**Ch Hash Interleaved Bit** (menu Memory Configuration), ` Setup+0x34E `, 1 B\.

Napoveda BIOSu: Select the BIT to be used for Channel Interleaved mode\. NOTE: BIT7 will interlave the channels at a 2 cacheline granularity, BIT8 at 4 and BIT9 at 8\.

Tovarni hodnota: ` "BIT07" `\.

Hodnoty:

 - ` "BIT06" ` = 0
 - ` "BIT07" ` = 1
 - ` "BIT08" ` = 2
 - ` "BIT09" ` = 3



*Type:*
null or one of “BIT06”, “BIT07”, “BIT08”, “BIT09”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ch-hash-mask



**Ch Hash Mask** (menu Memory Configuration), ` Setup+0x34C `, 2 B\.

Napoveda BIOSu: Set the BIT(s) to be included in the XOR function\. NOTE: BIT mask corresponds to BITS\[19:6]

Tovarni hodnota: ` 12494 `\.



*Type:*
null or integer between 1 and 16383 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ch-hash-support



**Ch Hash Support** (menu Memory Configuration), ` Setup+0x34B `, 1 B\.

Napoveda BIOSu: Enable or disable Channel Hash Support\. NOTE: ONLY if Memory interleaved Mode\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.change-settings-pnp0501-0-nv-0x001



**Change Settings** (menu Serial Port 1 Configuration), ` PNP0501_0_NV+0x001 `, 1 B\.

IO adresa a preruseni portu COM1\. (manual str\. 37)

Napoveda BIOSu: Select an optimal setting for Super IO device\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0: BIOS vybere sam
 - ` "IO=3F8h; IRQ=4;" ` = 1
 - ` "IO=3F8h; IRQ=3,4,5,6,7,10,11,12;" ` = 2
 - ` "IO=2F8h; IRQ=3,4,5,6,7,10,11,12;" ` = 3
 - ` "IO=3E8h; IRQ=3,4,5,6,7,10,11,12;" ` = 4
 - ` "IO=2E8h; IRQ=3,4,5,6,7,10,11,12;" ` = 5



*Type:*
null or one of “Auto”, “IO=3F8h; IRQ=4;”, “IO=3F8h; IRQ=3,4,5,6,7,10,11,12;”, “IO=2F8h; IRQ=3,4,5,6,7,10,11,12;”, “IO=3E8h; IRQ=3,4,5,6,7,10,11,12;”, “IO=2E8h; IRQ=3,4,5,6,7,10,11,12;”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.change-settings-pnp0501-1-nv-0x001



**Change Settings** (menu Serial Port 1 Configuration), ` PNP0501_1_NV+0x001 `, 1 B\.

IO adresa a preruseni portu COM1\. (manual str\. 37)

Napoveda BIOSu: Select an optimal setting for Super IO device\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0: BIOS vybere sam
 - ` "IO=2F8h; IRQ=3;" ` = 1
 - ` "IO=3F8h; IRQ=3,4,5,6,7,10,11,12;" ` = 2
 - ` "IO=2F8h; IRQ=3,4,5,6,7,10,11,12;" ` = 3
 - ` "IO=3E8h; IRQ=3,4,5,6,7,10,11,12;" ` = 4
 - ` "IO=2E8h; IRQ=3,4,5,6,7,10,11,12;" ` = 5



*Type:*
null or one of “Auto”, “IO=2F8h; IRQ=3;”, “IO=3F8h; IRQ=3,4,5,6,7,10,11,12;”, “IO=2F8h; IRQ=3,4,5,6,7,10,11,12;”, “IO=3E8h; IRQ=3,4,5,6,7,10,11,12;”, “IO=2E8h; IRQ=3,4,5,6,7,10,11,12;”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.change-settings-serial-port-2-configuration



**Change Settings** (menu Serial Port 2 Configuration), ` PNP0501_2_NV+0x001 `, 1 B\.

IO adresa a preruseni portu COM2\. (manual str\. 37)

Napoveda BIOSu: Select an optimal setting for Super IO device\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0: BIOS vybere sam
 - ` "IO=3E8h; IRQ=7;" ` = 1
 - ` "IO=3F8h; IRQ=3,4,5,6,7,10,11,12;" ` = 2
 - ` "IO=2F8h; IRQ=3,4,5,6,7,10,11,12;" ` = 3
 - ` "IO=3E8h; IRQ=3,4,5,6,7,10,11,12;" ` = 4
 - ` "IO=2E8h; IRQ=3,4,5,6,7,10,11,12;" ` = 5
 - ` "IO=2F0h; IRQ=3,4,5,6,7,10,11,12;" ` = 6
 - ` "IO=2E0h; IRQ=3,4,5,6,7,10,11,12;" ` = 7



*Type:*
null or one of “Auto”, “IO=3E8h; IRQ=7;”, “IO=3F8h; IRQ=3,4,5,6,7,10,11,12;”, “IO=2F8h; IRQ=3,4,5,6,7,10,11,12;”, “IO=3E8h; IRQ=3,4,5,6,7,10,11,12;”, “IO=2E8h; IRQ=3,4,5,6,7,10,11,12;”, “IO=2F0h; IRQ=3,4,5,6,7,10,11,12;”, “IO=2E0h; IRQ=3,4,5,6,7,10,11,12;”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.change-settings-serial-port-3-configuration



**Change Settings** (menu Serial Port 3 Configuration), ` PNP0501_3_NV+0x001 `, 1 B\.

IO adresa a preruseni portu COM3\. (manual str\. 37)

Napoveda BIOSu: Select an optimal setting for Super IO device\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0: BIOS vybere sam
 - ` "IO=2E8h; IRQ=7;" ` = 1
 - ` "IO=3F8h; IRQ=3,4,5,6,7,10,11,12;" ` = 2
 - ` "IO=2F8h; IRQ=3,4,5,6,7,10,11,12;" ` = 3
 - ` "IO=3E8h; IRQ=3,4,5,6,7,10,11,12;" ` = 4
 - ` "IO=2E8h; IRQ=3,4,5,6,7,10,11,12;" ` = 5
 - ` "IO=2F0h; IRQ=3,4,5,6,7,10,11,12;" ` = 6
 - ` "IO=2E0h; IRQ=3,4,5,6,7,10,11,12;" ` = 7



*Type:*
null or one of “Auto”, “IO=2E8h; IRQ=7;”, “IO=3F8h; IRQ=3,4,5,6,7,10,11,12;”, “IO=2F8h; IRQ=3,4,5,6,7,10,11,12;”, “IO=3E8h; IRQ=3,4,5,6,7,10,11,12;”, “IO=2E8h; IRQ=3,4,5,6,7,10,11,12;”, “IO=2F0h; IRQ=3,4,5,6,7,10,11,12;”, “IO=2E0h; IRQ=3,4,5,6,7,10,11,12;”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.channel-a-dimm-control



**Channel A DIMM Control** (menu Memory Configuration), ` Setup+0x32C `, 1 B\.

Napoveda BIOSu: Enable or disable dimms on channel A\.

Tovarni hodnota: ` "Disable DIMM1" `\.

Hodnoty:

 - ` "Enable Both DIMMS" ` = 0
 - ` "Disable DIMM0" ` = 1
 - ` "Disable DIMM1" ` = 2
 - ` "Disable Both DIMMS" ` = 3



*Type:*
null or one of “Enable Both DIMMS”, “Disable DIMM0”, “Disable DIMM1”, “Disable Both DIMMS”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.channel-b-dimm-control



**Channel B DIMM Control** (menu Memory Configuration), ` Setup+0x32D `, 1 B\.

Napoveda BIOSu: Enable or disable dimms on Channel B\.

Tovarni hodnota: ` "Disable Both DIMMS" `\.

Hodnoty:

 - ` "Enable Both DIMMS" ` = 0
 - ` "Disable DIMM0" ` = 1
 - ` "Disable DIMM1" ` = 2
 - ` "Disable Both DIMMS" ` = 3



*Type:*
null or one of “Enable Both DIMMS”, “Disable DIMM0”, “Disable DIMM1”, “Disable Both DIMMS”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.chap-device-b0-d7-f0



**CHAP Device (B0:D7:F0)** (menu System Agent (SA) Configuration), ` Setup+0x310 `, 1 B\.

Napoveda BIOSu: Enable or disable SA CHAP Device\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.choose-serial-port-mode-serial-port-2-configuration



**Choose Serial Port Mode** (menu Serial Port 2 Configuration), ` Setup+0x3F7 `, 1 B\.

Elektricke rozhrani portu COM2\.

Napoveda BIOSu: Change the Serial Port Mode\.

Tovarni hodnota: ` "RS-232 Mode" `\.

Hodnoty:

 - ` "RS-232 Mode" ` = 0: RS-232
 - ` "RS-422 Mode" ` = 1: RS-422 (ctyrdratove)
 - ` "RS-485 Mode" ` = 2: RS-485 (dvoudratove, polovicni duplex)



*Type:*
null or one of “RS-232 Mode”, “RS-422 Mode”, “RS-485 Mode”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.choose-serial-port-mode-serial-port-3-configuration



**Choose Serial Port Mode** (menu Serial Port 3 Configuration), ` Setup+0x3F8 `, 1 B\.

Elektricke rozhrani portu COM3\.

Napoveda BIOSu: Change the Serial Port Mode\.

Tovarni hodnota: ` "RS-232 Mode" `\.

Hodnoty:

 - ` "RS-232 Mode" ` = 0: RS-232
 - ` "RS-422 Mode" ` = 1: RS-422 (ctyrdratove)
 - ` "RS-485 Mode" ` = 2: RS-485 (dvoudratove, polovicni duplex)



*Type:*
null or one of “RS-232 Mode”, “RS-422 Mode”, “RS-485 Mode”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.clkrun-logic



**CLKRUN\# Logic** (menu PCH-IO Configuration), ` Setup+0x08C `, 1 B\.

Napoveda BIOSu: Enable the CLKRUN\# logic to stop the PCI clocks\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.closed-loop-therm-manage



**Closed Loop Therm Manage** (menu Memory Thermal Reporting), ` Setup+0x350 `, 1 B\.

Napoveda BIOSu: Enable: CLTM pcode algorithm will be used\. Note: CLTM will preceed OLTM\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.clpm



**CLPM** (menu DPTF Configuration), ` Setup+0x45D `, 1 B\.

Napoveda BIOSu: Current Low Power Mode Setting\.

Tovarni hodnota: ` "Disable LPM" `\.

Hodnoty:

 - ` "Disable LPM" ` = 0
 - ` "Enable LPM" ` = 1
 - ` "Application Specific LPM" ` = 2
 - ` "Use the LPM setting as requested by the OS" ` = 3



*Type:*
null or one of “Disable LPM”, “Enable LPM”, “Application Specific LPM”, “Use the LPM setting as requested by the OS”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.clpo-enable



**CLPO Enable** (menu DPTF Configuration), ` Setup+0x456 `, 1 B\.

Napoveda BIOSu: Instructs the policy to use Active Cores if they are available\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.clpo-performance-control



**CLPO Performance Control** (menu DPTF Configuration), ` Setup+0x45A `, 1 B\.

Napoveda BIOSu: Instructs the policy whether to use Core offlining or SMT offlining if Active core control is enabled to be used in P1 or when performance control is applied\.

Tovarni hodnota: ` "Core Off lining" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "SMT Off lining" ` = 1
 - ` "Core Off lining" ` = 2



*Type:*
null or one of “Disabled”, “SMT Off lining”, “Core Off lining”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.clpo-power-control



**CLPO Power Control** (menu DPTF Configuration), ` Setup+0x459 `, 1 B\.

Napoveda BIOSu: Instructs the policy whether to use Core offlining or SMT offlining if Active core control is enabled to be used in P0 or when power control is applied\.

Tovarni hodnota: ` "SMT Off lining" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "SMT Off lining" ` = 1
 - ` "Core Off lining" ` = 2



*Type:*
null or one of “Disabled”, “SMT Off lining”, “Core Off lining”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.clpo-start-pstate



**CLPO Start PState** (menu DPTF Configuration), ` Setup+0x457 `, 1 B\.

Napoveda BIOSu: Instructs the policy when to initiate Active Core control if enabled\. Note: 16=LFM\.

Tovarni hodnota: ` 16 `\.



*Type:*
null or integer between 0 and 16 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.clpo-step-size



**CLPO Step size** (menu DPTF Configuration), ` Setup+0x458 `, 1 B\.

Napoveda BIOSu: Instructs the policy to take away logical processores in the specified percentage steps\.

Tovarni hodnota: ` 50 `\.



*Type:*
null or integer between 0 and 100 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.config-tdp



**Config TDP** (menu DPTF Configuration), ` Setup+0x45B `, 1 B\.

Napoveda BIOSu: Enable/Disable Config TDP\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.config-tdp-lock



**Config TDP LOCK** (menu CPU Configuration), ` Setup+0x056 `, 1 B\.

Napoveda BIOSu: Lock the Config TDP Control register

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.configurable-tdp-level



**Configurable TDP Level** (menu CPU Configuration), ` Setup+0x055 `, 1 B\.

Napoveda BIOSu: Allow reconfiguration of TDP levels base on current power and thermal delivery capabilities of the system\.

Tovarni hodnota: ` "TDP NOMINAL" `\.

Hodnoty:

 - ` "TDP NOMINAL" ` = 0
 - ` "TDP DOWN" ` = 1
 - ` "TDP UP" ` = 2
 - ` "Disabled" ` = 255



*Type:*
null or one of “TDP NOMINAL”, “TDP DOWN”, “TDP UP”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.console-redirection-0x47a



**Console Redirection** (menu Serial Port Console Redirection), ` Setup+0x47A `, 1 B\.

Presmerovani konzole BIOSu na seriovy port (terminal, Windows EMS)\. (manual str\. 38)

Napoveda BIOSu: Console Redirection Enable or Disable\.

Tovarni hodnota: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.console-redirection-0x47b



**Console Redirection** (menu Serial Port Console Redirection), ` Setup+0x47B `, 1 B\.

Presmerovani konzole BIOSu na seriovy port (terminal, Windows EMS)\. (manual str\. 38)

Napoveda BIOSu: Console Redirection Enable or Disable\.

Tovarni hodnota: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.console-redirection-0x48a



**Console Redirection** (menu Serial Port Console Redirection), ` Setup+0x48A `, 1 B\.

Presmerovani konzole BIOSu na seriovy port (terminal, Windows EMS)\. (manual str\. 38)

Napoveda BIOSu: Console Redirection Enable or Disable\.

Tovarni hodnota: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cooling-mode-policy



**Cooling Mode Policy** (menu Policy Configuration), ` Setup+0x466 `, 1 B\.

Napoveda BIOSu: Enable/Disable Cooling Mode Policy\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cpu-aes



**CPU AES** (menu CPU Configuration), ` Setup+0x047 `, 1 B\.

Instrukce AES-NI pro hardwarove sifrovani\.

Napoveda BIOSu: Enable/Disable CPU Advanced Encryption Standard instructions

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cpu-c-states



**CPU C states** (menu CPU Configuration), ` Setup+0x051 `, 1 B\.

Zapne usporne stavy CPU C3 a hlubsi\.

Napoveda BIOSu: Enable or disable CPU C states

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cpu-c10-report



**CPU C10 report** (menu CPU Configuration), ` Setup+0x067 `, 1 B\.

Napoveda BIOSu: Enable/Disable CPU C10 report to OS

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cpu-c3-report



**CPU C3 Report** (menu CPU Configuration), ` Setup+0x052 `, 1 B\.

Napoveda BIOSu: Enable/Disable CPU C3 report to OS

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cpu-c6-report



**CPU C6 report** (menu CPU Configuration), ` Setup+0x053 `, 1 B\.

Napoveda BIOSu: Enable/Disable CPU C6 report to OS

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cpu-c7-report



**CPU C7 report** (menu CPU Configuration), ` Setup+0x054 `, 1 B\.

Napoveda BIOSu: Enable/Disable CPU C7 report to OS

Tovarni hodnota: ` "CPU C7s" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "CPU C7" ` = 1
 - ` "CPU C7s" ` = 2



*Type:*
null or one of “Disabled”, “CPU C7”, “CPU C7s”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cpu-c8-report



**CPU C8 report** (menu CPU Configuration), ` Setup+0x065 `, 1 B\.

Napoveda BIOSu: Enable/Disable CPU C8 report to OS

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cpu-c9-report



**CPU C9 report** (menu CPU Configuration), ` Setup+0x066 `, 1 B\.

Napoveda BIOSu: Enable/Disable CPU C9 report to OS

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cpu-energy-read



**CPU Energy Read** (menu bez titulku), ` Setup+0x22A `, 1 B\.

Napoveda BIOSu: CPU Energy Read Enable

Tovarni hodnota: true\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cpu-power-limit1



**Cpu Power Limit1** (menu CPU Configuration), ` Setup+0x04B `, 1 B\.

Napoveda BIOSu: Cpu Power Limit1 value

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cpu-power-limit1-time



**Cpu Power Limit1 Time** (menu CPU Configuration), ` Setup+0x04D `, 1 B\.

Napoveda BIOSu: Time window which the Power Limit1 is maintained\.

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cpu-power-limit2



**Cpu Power Limit2** (menu CPU Configuration), ` Setup+0x04C `, 1 B\.

Napoveda BIOSu: Cpu Power Limit2 value

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cpu-power-limit3



**Cpu Power Limit3** (menu CPU Configuration), ` Setup+0x07A `, 1 B\.

Napoveda BIOSu: Cpu Power Limit3 value

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cpu-power-limit3-duty-cycle



**Cpu Power Limit3 Duty Cycle** (menu CPU Configuration), ` Setup+0x07C `, 1 B\.

Napoveda BIOSu: Specify the duty cycle in percentage that the CPU is required to maintain over the configured Power Limit3 time windows\.

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 100 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cpu-power-limit3-time



**Cpu Power Limit3 Time** (menu CPU Configuration), ` Setup+0x07B `, 1 B\.

Napoveda BIOSu: Time window which the Power Limit3 is maintained\.

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cpu-sa-audio-device-b0-d3-f0



**CPU SA Audio Device (B0:D3:F0)** (menu System Agent (SA) Configuration), ` Setup+0x312 `, 1 B\.

Napoveda BIOSu: Enable or disable CPU SA Audio Device\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cpu-temp-read



**CPU Temp Read** (menu bez titulku), ` Setup+0x229 `, 1 B\.

Napoveda BIOSu: CPU Temperature Read Enable

Tovarni hodnota: true\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.critical-battery-wake-threshold



**Critical battery wake threshold** (menu bez titulku), ` Setup+0x3B9 `, 1 B\.

Napoveda BIOSu: Wake by critical battery event when battery capacity reached the threshold \[0 - 100]\.

Tovarni hodnota: ` 10 `\.



*Type:*
null or integer between 0 and 100 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.critical-policy



**Critical Policy** (menu Policy Configuration), ` Setup+0x465 `, 1 B\.

Napoveda BIOSu: Enable/Disable Critical Policy\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.critical-thermal-trip-point-0x432



**Critical Thermal Trip Point** (menu DPTF Configuration), ` Setup+0x432 `, 1 B\.

Napoveda BIOSu: This value controls the temperature of the ACPI Critical Thermal Trip Point\.

Tovarni hodnota: ` "103 C" `\.

Hodnoty:

 - ` "15 C" ` = 15
 - ` "23 C" ` = 23
 - ` "31 C" ` = 31
 - ` "39 C" ` = 39
 - ` "47 C" ` = 47
 - ` "55 C" ` = 55
 - ` "63 C" ` = 63
 - ` "71 C" ` = 71
 - ` "79 C" ` = 79
 - ` "87 C" ` = 87
 - ` "95 C" ` = 95
 - ` "103 C" ` = 103
 - ` "111 C" ` = 111
 - ` "119 C" ` = 119
 - ` "Disabled" ` = 127



*Type:*
null or one of “15 C”, “23 C”, “31 C”, “39 C”, “47 C”, “55 C”, “63 C”, “71 C”, “79 C”, “87 C”, “95 C”, “103 C”, “111 C”, “119 C”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.critical-thermal-trip-point-0x437



**Critical Thermal Trip Point** (menu DPTF Configuration), ` Setup+0x437 `, 1 B\.

Napoveda BIOSu: This value controls the temperature of the ACPI Critical Thermal Trip Point\.

Tovarni hodnota: ` "103 C" `\.

Hodnoty:

 - ` "15 C" ` = 15
 - ` "23 C" ` = 23
 - ` "31 C" ` = 31
 - ` "39 C" ` = 39
 - ` "47 C" ` = 47
 - ` "55 C" ` = 55
 - ` "63 C" ` = 63
 - ` "71 C" ` = 71
 - ` "79 C" ` = 79
 - ` "87 C" ` = 87
 - ` "95 C" ` = 95
 - ` "103 C" ` = 103
 - ` "111 C" ` = 111
 - ` "119 C" ` = 119
 - ` "Disabled" ` = 127



*Type:*
null or one of “15 C”, “23 C”, “31 C”, “39 C”, “47 C”, “55 C”, “63 C”, “71 C”, “79 C”, “87 C”, “95 C”, “103 C”, “111 C”, “119 C”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.critical-thermal-trip-point-0x43c



**Critical Thermal Trip Point** (menu DPTF Configuration), ` Setup+0x43C `, 1 B\.

Napoveda BIOSu: This value controls the temperature of the ACPI Critical Thermal Trip Point\.

Tovarni hodnota: ` "103 C" `\.

Hodnoty:

 - ` "15 C" ` = 15
 - ` "23 C" ` = 23
 - ` "31 C" ` = 31
 - ` "39 C" ` = 39
 - ` "47 C" ` = 47
 - ` "55 C" ` = 55
 - ` "63 C" ` = 63
 - ` "71 C" ` = 71
 - ` "79 C" ` = 79
 - ` "87 C" ` = 87
 - ` "95 C" ` = 95
 - ` "103 C" ` = 103
 - ` "111 C" ` = 111
 - ` "119 C" ` = 119
 - ` "Disabled" ` = 127



*Type:*
null or one of “15 C”, “23 C”, “31 C”, “39 C”, “47 C”, “55 C”, “63 C”, “71 C”, “79 C”, “87 C”, “95 C”, “103 C”, “111 C”, “119 C”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.critical-thermal-trip-point-0x441



**Critical Thermal Trip Point** (menu DPTF Configuration), ` Setup+0x441 `, 1 B\.

Napoveda BIOSu: This value controls the temperature of the ACPI Critical Thermal Trip Point\.

Tovarni hodnota: ` "103 C" `\.

Hodnoty:

 - ` "15 C" ` = 15
 - ` "23 C" ` = 23
 - ` "31 C" ` = 31
 - ` "39 C" ` = 39
 - ` "47 C" ` = 47
 - ` "55 C" ` = 55
 - ` "63 C" ` = 63
 - ` "71 C" ` = 71
 - ` "79 C" ` = 79
 - ` "87 C" ` = 87
 - ` "95 C" ` = 95
 - ` "103 C" ` = 103
 - ` "111 C" ` = 111
 - ` "119 C" ` = 119
 - ` "Disabled" ` = 127



*Type:*
null or one of “15 C”, “23 C”, “31 C”, “39 C”, “47 C”, “55 C”, “63 C”, “71 C”, “79 C”, “87 C”, “95 C”, “103 C”, “111 C”, “119 C”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.critical-thermal-trip-point-0x446



**Critical Thermal Trip Point** (menu DPTF Configuration), ` Setup+0x446 `, 1 B\.

Napoveda BIOSu: This value controls the temperature of the ACPI Critical Thermal Trip Point\.

Tovarni hodnota: ` "103 C" `\.

Hodnoty:

 - ` "15 C" ` = 15
 - ` "23 C" ` = 23
 - ` "31 C" ` = 31
 - ` "39 C" ` = 39
 - ` "47 C" ` = 47
 - ` "55 C" ` = 55
 - ` "63 C" ` = 63
 - ` "71 C" ` = 71
 - ` "79 C" ` = 79
 - ` "87 C" ` = 87
 - ` "95 C" ` = 95
 - ` "103 C" ` = 103
 - ` "111 C" ` = 111
 - ` "119 C" ` = 119
 - ` "Disabled" ` = 127



*Type:*
null or one of “15 C”, “23 C”, “31 C”, “39 C”, “47 C”, “55 C”, “63 C”, “71 C”, “79 C”, “87 C”, “95 C”, “103 C”, “111 C”, “119 C”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.critical-thermal-trip-point-0x44b



**Critical Thermal Trip Point** (menu DPTF Configuration), ` Setup+0x44B `, 1 B\.

Napoveda BIOSu: This value controls the temperature of the ACPI Critical Thermal Trip Point\.

Tovarni hodnota: ` "103 C" `\.

Hodnoty:

 - ` "15 C" ` = 15
 - ` "23 C" ` = 23
 - ` "31 C" ` = 31
 - ` "39 C" ` = 39
 - ` "47 C" ` = 47
 - ` "55 C" ` = 55
 - ` "63 C" ` = 63
 - ` "71 C" ` = 71
 - ` "79 C" ` = 79
 - ` "87 C" ` = 87
 - ` "95 C" ` = 95
 - ` "103 C" ` = 103
 - ` "111 C" ` = 111
 - ` "119 C" ` = 119
 - ` "Disabled" ` = 127



*Type:*
null or one of “15 C”, “23 C”, “31 C”, “39 C”, “47 C”, “55 C”, “63 C”, “71 C”, “79 C”, “87 C”, “95 C”, “103 C”, “111 C”, “119 C”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.critical-thermal-trip-point-0x450



**Critical Thermal Trip Point** (menu DPTF Configuration), ` Setup+0x450 `, 1 B\.

Napoveda BIOSu: This value controls the temperature of the ACPI Critical Thermal Trip Point\.

Tovarni hodnota: ` "103 C" `\.

Hodnoty:

 - ` "15 C" ` = 15
 - ` "23 C" ` = 23
 - ` "31 C" ` = 31
 - ` "39 C" ` = 39
 - ` "47 C" ` = 47
 - ` "55 C" ` = 55
 - ` "63 C" ` = 63
 - ` "71 C" ` = 71
 - ` "79 C" ` = 79
 - ` "87 C" ` = 87
 - ` "95 C" ` = 95
 - ` "103 C" ` = 103
 - ` "111 C" ` = 111
 - ` "119 C" ` = 119
 - ` "Disabled" ` = 127



*Type:*
null or one of “15 C”, “23 C”, “31 C”, “39 C”, “47 C”, “55 C”, “63 C”, “71 C”, “79 C”, “87 C”, “95 C”, “103 C”, “111 C”, “119 C”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cs-pl1-limit



**CS PL1 Limit** (menu Platform Misc Configuration), ` Setup+0x429 `, 1 B\.

Napoveda BIOSu: Limit PL1 (Power Limit 1) while in Connected Standby

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cs-pl1-value



**CS PL1 Value** (menu Platform Misc Configuration), ` Setup+0x42A `, 2 B\.

Napoveda BIOSu: PL1 value is in milliwatts with 125 step value

Tovarni hodnota: ` 4500 `\.



*Type:*
null or integer between 3000 and 20000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cto-pci-express-root-port-1



**CTO** (menu PCI Express Root Port 1), ` Setup+0x0CC `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Completion Timer TO\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cto-pci-express-root-port-2



**CTO** (menu PCI Express Root Port 2), ` Setup+0x0CD `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Completion Timer TO\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cto-pci-express-root-port-3



**CTO** (menu PCI Express Root Port 3), ` Setup+0x0CE `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Completion Timer TO\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cto-pci-express-root-port-4



**CTO** (menu PCI Express Root Port 4), ` Setup+0x0CF `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Completion Timer TO\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cto-pci-express-root-port-5



**CTO** (menu PCI Express Root Port 5), ` Setup+0x0D0 `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Completion Timer TO\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cto-pci-express-root-port-6



**CTO** (menu PCI Express Root Port 6), ` Setup+0x0D1 `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Completion Timer TO\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cto-pci-express-root-port-7



**CTO** (menu PCI Express Root Port 7), ` Setup+0x0D2 `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Completion Timer TO\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cto-pci-express-root-port-8



**CTO** (menu PCI Express Root Port 8), ` Setup+0x0D3 `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Completion Timer TO\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cypress-touchpad



**Cypress Touchpad** (menu LPSS Configuration), ` Setup+0x257 `, 1 B\.

Napoveda BIOSu: Enables/Disables the Cypress Touchpad

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.d0-delay-0x270



**D0 delay** (menu LPSS Configuration), ` Setup+0x270 `, 2 B\.

Napoveda BIOSu: D0 delay

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 10000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.d0-delay-0x288



**D0 delay** (menu LPSS Configuration), ` Setup+0x288 `, 2 B\.

Napoveda BIOSu: D0 delay

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 10000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.data-bits-0x471



**Data Bits** (menu bez titulku), ` Setup+0x471 `, 1 B\.

Napoveda BIOSu: Data Bits

Tovarni hodnota: ` "8" `\.

Hodnoty:

 - ` "7" ` = 7
 - ` "8" ` = 8



*Type:*
null or one of “7”, “8”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.data-bits-com0



**Data Bits** (menu COM0), ` Setup+0x470 `, 1 B\.

Napoveda BIOSu: Data Bits

Tovarni hodnota: ` "8" `\.

Hodnoty:

 - ` "7" ` = 7
 - ` "8" ` = 8



*Type:*
null or one of “7”, “8”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ddr-power-limit1



**DDR Power Limit1** (menu CPU Configuration), ` Setup+0x04E `, 1 B\.

Napoveda BIOSu: DDR Power Limit1 value

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ddr-power-limit1-time



**DDR Power Limit1 Time** (menu CPU Configuration), ` Setup+0x050 `, 1 B\.

Napoveda BIOSu: Time window which the DDR Power Limit1 is maintained\.

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ddr-power-limit2



**DDR Power Limit2** (menu CPU Configuration), ` Setup+0x04F `, 1 B\.

Napoveda BIOSu: DDR Power Limit2 value

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ddr-powerdown-and-idle-counter



**DDR PowerDown and idle counter** (menu Memory Power and Thermal Throttling), ` Setup+0x33E `, 1 B\.

Napoveda BIOSu: BIOS: BIOS is in countrol of DDR CKE mode and idle timer value\. PCODE: pcode will manage the modes\.

Tovarni hodnota: ` "BIOS" `\.

Hodnoty:

 - ` "PCODE" ` = 0
 - ` "BIOS" ` = 128



*Type:*
null or one of “PCODE”, “BIOS”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ddr-powerdown-and-idle-counter-for-lpddr



**DDR PowerDown and idle counter For LPDDR** (menu Memory Power and Thermal Throttling), ` Setup+0x391 `, 1 B\.

Napoveda BIOSu: For LPDDR Only: BIOS: BIOS is in control of DDR CKE mode and idle timer value\. PCODE: pcode will manage the modes\.

Tovarni hodnota: ` "PCODE" `\.

Hodnoty:

 - ` "PCODE" ` = 0
 - ` "BIOS" ` = 1



*Type:*
null or one of “PCODE”, “BIOS”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ddr-reset-wait-time



**DDR Reset Wait Time** (menu Memory Configuration), ` Setup+0x333 `, 4 B\.

Napoveda BIOSu: The value of ns to wait for switch DDR voltage, minimum 20ns\.

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 3000000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ddr-selection



**DDR Selection** (menu bez titulku), ` Setup+0x332 `, 1 B\.

Napoveda BIOSu: DDR3 or DDR3L Selection\.

Tovarni hodnota: ` "DDR3" `\.

Hodnoty:

 - ` "DDR3" ` = 0
 - ` "DDR3L" ` = 1
 - ` "Auto" ` = 2



*Type:*
null or one of “DDR3”, “DDR3L”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.debug-interface



**Debug Interface** (menu CPU Configuration), ` Setup+0x068 `, 1 B\.

Napoveda BIOSu: Enable/Disable Cpu debug feature\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.debug-interface-lock



**Debug Interface Lock** (menu CPU Configuration), ` Setup+0x069 `, 1 B\.

Napoveda BIOSu: Lock Cpu debug feature setting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.deepsx-power-policies-0x085



**DeepSx Power Policies** (menu PCH-IO Configuration), ` Setup+0x085 `, 1 B\.

Napoveda BIOSu: Configure the DeepSx Mode configuration\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled in S5/Battery" ` = 1
 - ` "Enabled in S4-S5/Battery" ` = 3
 - ` "Enabled in S3-S4-S5/Battery" ` = 5



*Type:*
null or one of “Disabled”, “Enabled in S5/Battery”, “Enabled in S4-S5/Battery”, “Enabled in S3-S4-S5/Battery”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.deepsx-power-policies-0x086



**DeepSx Power Policies** (menu PCH-IO Configuration), ` Setup+0x086 `, 1 B\.

Napoveda BIOSu: Configure the DeepSx Mode configuration\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled in S5" ` = 2
 - ` "Enabled in S4-S5" ` = 4



*Type:*
null or one of “Disabled”, “Enabled in S5”, “Enabled in S4-S5”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.delay-time-0x3e7



**Delay Time** (menu Info Report Configuration), ` Setup+0x3E7 `, 1 B\.

Napoveda BIOSu: Post Report Wait Time: 0 ~ 10 Seconds

Tovarni hodnota: ` "0" `\.

Hodnoty:

 - ` "0" ` = 0
 - ` "1" ` = 1
 - ` "2" ` = 2
 - ` "3" ` = 3
 - ` "4" ` = 4
 - ` "5" ` = 5
 - ` "6" ` = 6
 - ` "7" ` = 7
 - ` "8" ` = 8
 - ` "9" ` = 9
 - ` "10" ` = 10
 - ` "Until Press ESC" ` = 11



*Type:*
null or one of “0”, “1”, “2”, “3”, “4”, “5”, “6”, “7”, “8”, “9”, “10”, “Until Press ESC”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.delay-time-0x3eb



**Delay Time** (menu Info Report Configuration), ` Setup+0x3EB `, 1 B\.

Napoveda BIOSu: Summary Screen Wait Time: 0 ~ 10 Seconds

Tovarni hodnota: ` "5" `\.

Hodnoty:

 - ` "0" ` = 0
 - ` "1" ` = 1
 - ` "2" ` = 2
 - ` "3" ` = 3
 - ` "4" ` = 4
 - ` "5" ` = 5
 - ` "6" ` = 6
 - ` "7" ` = 7
 - ` "8" ` = 8
 - ` "9" ` = 9
 - ` "10" ` = 10
 - ` "Until Press ESC" ` = 11



*Type:*
null or one of “0”, “1”, “2”, “3”, “4”, “5”, “6”, “7”, “8”, “9”, “10”, “Until Press ESC”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.detect-non-compliance-device-nb-pcie-configuration



**Detect Non-Compliance Device** (menu NB PCIe Configuration), ` Setup+0x321 `, 1 B\.

Napoveda BIOSu: Detect Non-Compliance PCI Express Device in PEG

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.detect-non-compliance-device-pci-express-root-port-1



**Detect Non-Compliance Device** (menu PCI Express Root Port 1), ` Setup+0x114 `, 1 B\.

Napoveda BIOSu: Detect Non-Compliance PCI Express Device\. If enable, it will take more time at POST time\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.detect-non-compliance-device-pci-express-root-port-2



**Detect Non-Compliance Device** (menu PCI Express Root Port 2), ` Setup+0x115 `, 1 B\.

Napoveda BIOSu: Detect Non-Compliance PCI Express Device\. If enable, it will take more time at POST time\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.detect-non-compliance-device-pci-express-root-port-3



**Detect Non-Compliance Device** (menu PCI Express Root Port 3), ` Setup+0x116 `, 1 B\.

Napoveda BIOSu: Detect Non-Compliance PCI Express Device\. If enable, it will take more time at POST time\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.detect-non-compliance-device-pci-express-root-port-4



**Detect Non-Compliance Device** (menu PCI Express Root Port 4), ` Setup+0x117 `, 1 B\.

Napoveda BIOSu: Detect Non-Compliance PCI Express Device\. If enable, it will take more time at POST time\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.detect-non-compliance-device-pci-express-root-port-5



**Detect Non-Compliance Device** (menu PCI Express Root Port 5), ` Setup+0x118 `, 1 B\.

Napoveda BIOSu: Detect Non-Compliance PCI Express Device\. If enable, it will take more time at POST time\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.detect-non-compliance-device-pci-express-root-port-6



**Detect Non-Compliance Device** (menu PCI Express Root Port 6), ` Setup+0x119 `, 1 B\.

Napoveda BIOSu: Detect Non-Compliance PCI Express Device\. If enable, it will take more time at POST time\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.detect-non-compliance-device-pci-express-root-port-7



**Detect Non-Compliance Device** (menu PCI Express Root Port 7), ` Setup+0x11A `, 1 B\.

Napoveda BIOSu: Detect Non-Compliance PCI Express Device\. If enable, it will take more time at POST time\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.detect-non-compliance-device-pci-express-root-port-8



**Detect Non-Compliance Device** (menu PCI Express Root Port 8), ` Setup+0x11B `, 1 B\.

Napoveda BIOSu: Detect Non-Compliance PCI Express Device\. If enable, it will take more time at POST time\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.device-power-up-delay



**Device power-up delay** (menu USB Configuration), ` UsbSupport+0x01C `, 1 B\.

Jak dlouho cekat, nez se zarizeni ohlasi radici\. Auto = 100 ms pro korenovy port, u hubu dle deskriptoru\. (manual str\. 35)

Napoveda BIOSu: Maximum time the device will take before it properly reports itself to the Host Controller\. ‘Auto’ uses default value: for a Root port it is 100 ms, for a Hub port the delay is taken from Hub descriptor\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0: vychozi hodnoty
 - ` "Manual" ` = 1: cas zadany v sekundach



*Type:*
null or one of “Auto”, “Manual”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.device-power-up-delay-in-seconds

**Device power-up delay in seconds** (menu USB Configuration), ` UsbSupport+0x01D `, 1 B\.

Napoveda BIOSu: Delay range is 1…40 seconds, in one second increments

Tovarni hodnota: neuvedena\.



*Type:*
null or integer between 1 and 40 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.device-reset-time-out



**Device reset time-out** (menu USB Configuration), ` UsbSupport+0x008 `, 1 B\.

Limit prikazu Start Unit pro USB disky\. (manual str\. 35)

Napoveda BIOSu: USB mass storage device Start Unit command time-out\.

Tovarni hodnota: ` "20 sec" `\.

Hodnoty:

 - ` "10 sec" ` = 0
 - ` "20 sec" ` = 1
 - ` "30 sec" ` = 2
 - ` "40 sec" ` = 3



*Type:*
null or one of “10 sec”, “20 sec”, “30 sec”, “40 sec”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.device-sleep-0x1ff



**Device Sleep** (menu SATA Configuration), ` Setup+0x1FF `, 1 B\.

Napoveda BIOSu: mSata for RTD3

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.device-sleep-0x200



**Device Sleep** (menu SATA Configuration), ` Setup+0x200 `, 1 B\.

Napoveda BIOSu: mSata for RTD3

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.device-sleep-0x201



**Device Sleep** (menu SATA Configuration), ` Setup+0x201 `, 1 B\.

Napoveda BIOSu: mSata for RTD3

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.device-sleep-0x202



**Device Sleep** (menu SATA Configuration), ` Setup+0x202 `, 1 B\.

Napoveda BIOSu: mSata for RTD3

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dimm-alert



**DIMM Alert** (menu bez titulku), ` Setup+0x230 `, 1 B\.

Napoveda BIOSu: DIMM Alert pin enable

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dimm-exit-mode



**DIMM Exit Mode** (menu Memory Configuration), ` Setup+0x33B `, 1 B\.

Napoveda BIOSu: DIMM Exit Mode Control

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Slow Exit" ` = 0
 - ` "Fast Exit" ` = 1
 - ` "Auto" ` = 255



*Type:*
null or one of “Slow Exit”, “Fast Exit”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dimm-profile



**DIMM profile** (menu Memory Configuration), ` Setup+0x337 `, 1 B\.

Napoveda BIOSu: Select DIMM timing profile that should be used\.

Tovarni hodnota: ` "Default DIMM profile" `\.

Hodnoty:

 - ` "Default DIMM profile" ` = 0
 - ` "Custom Profile" ` = 1
 - ` "XMP Profile 1" ` = 2
 - ` "XMP Profile 2" ` = 3



*Type:*
null or one of “Default DIMM profile”, “Custom Profile”, “XMP Profile 1”, “XMP Profile 2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dimm1-ts-read



**DIMM1 TS READ** (menu Platform Thermal Configuration), ` Setup+0x234 `, 1 B\.

Napoveda BIOSu: DIMM1 Thermal Sensor Read Enable

Tovarni hodnota: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dimm2-ts-read



**DIMM2 TS READ** (menu Platform Thermal Configuration), ` Setup+0x235 `, 1 B\.

Napoveda BIOSu: DIMM2 Thermal Sensor Read Enable

Tovarni hodnota: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dimm3-ts-read



**DIMM3 TS READ** (menu Platform Thermal Configuration), ` Setup+0x236 `, 1 B\.

Napoveda BIOSu: DIMM3 Thermal Sensor Read Enable

Tovarni hodnota: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dimm4-ts-read



**DIMM4 TS READ** (menu Platform Thermal Configuration), ` Setup+0x237 `, 1 B\.

Napoveda BIOSu: DIMM4 Thermal Sensor Read Enable

Tovarni hodnota: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.disable-me



**Disable ME** (menu AMT Configuration), ` Setup+0x3DF `, 1 B\.

Docasne vypne Intel ME (soft disable)\. (manual str\. 33)

Napoveda BIOSu: Set ME to Soft Temporary Disabled\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: ME bezi
 - ` "Enabled" ` = 1: ME docasne vypnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.display-logic



**Display Logic** (menu PCH-IO Configuration), ` Setup+0x08E `, 1 B\.

Napoveda BIOSu: Enable or disable the PCH Display logic\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.display-participant



**Display participant** (menu DPTF Configuration), ` Setup+0x460 `, 1 B\.

Napoveda BIOSu: Enable/Disable the Display participant\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dll-weak-lock-support



**DLL Weak Lock Support** (menu Memory Configuration), ` Setup+0x341 `, 1 B\.

Napoveda BIOSu: Enable or disable Dll Weak lock support\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dma-controller



**DMA Controller** (menu LPSS Configuration), ` Setup+0x242 `, 1 B\.

Napoveda BIOSu: Enables/Disables the LPSS Controller

Tovarni hodnota: ` "Auto (depends on OS)" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1
 - ` "Auto (depends on OS)" ` = 2



*Type:*
null or one of “Disabled”, “Enabled”, “Auto (depends on OS)”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dmi-de-emphasis-control



**DMI De-emphasis Control** (menu DMI Configuration), ` Setup+0x31A `, 1 B\.

Napoveda BIOSu: Configure the De-emphasis control on DMI

Tovarni hodnota: ` "-6 dB" `\.

Hodnoty:

 - ` "-6 dB" ` = 0
 - ` "-3.5 dB" ` = 1



*Type:*
null or one of “-6 dB”, “-3\.5 dB”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dmi-extended-synch-control



**DMI Extended Synch Control** (menu DMI Configuration), ` Setup+0x31D `, 1 B\.

Napoveda BIOSu: Enable DMI Extended Synchronization\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dmi-gen-2



**DMI Gen 2** (menu DMI Configuration), ` Setup+0x319 `, 1 B\.

Napoveda BIOSu: Enable or disable DMI Gen 2/nAuto means Disabled for IVB A0 MB/DT and IVB B0 MB, Enabled for other CPUs\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1
 - ` "Auto" ` = 2



*Type:*
null or one of “Disabled”, “Enabled”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dmi-iot



**DMI IOT** (menu DMI Configuration), ` Setup+0x31B `, 1 B\.

Napoveda BIOSu: Enable/Disable DMI IOT

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dmi-link-aspm-control-dmi-configuration



**DMI Link ASPM Control** (menu DMI Configuration), ` Setup+0x31C `, 1 B\.

Uspora energie linky DMI mezi CPU a PCH\. (manual str\. 45)

Napoveda BIOSu: Enable or disable the control of Active State Power Management on SA side of the DMI Link\.

Tovarni hodnota: ` "L0sL1" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "L0s" ` = 1
 - ` "L1" ` = 2
 - ` "L0sL1" ` = 3



*Type:*
null or one of “Disabled”, “L0s”, “L1”, “L0sL1”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dmi-link-aspm-control-pci-express-configuration



**DMI Link ASPM Control** (menu PCI Express Configuration), ` Setup+0x095 `, 1 B\.

Uspora energie linky DMI mezi CPU a PCH\. (manual str\. 45)

Napoveda BIOSu: The control of Active State Power Management on both NB side and SB side of the DMI Link\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dmi-link-extended-synch-control



**DMI Link Extended Synch Control** (menu PCI Express Configuration), ` Setup+0x096 `, 1 B\.

Prodlouzena synchronizace linky DMI\. (manual str\. 45)

Napoveda BIOSu: The control of Extended Synch on SB side of the DMI Link\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dmi-peg-ratio-iccadvancedsetupdatavar-0x040



**DMI/PEG Ratio** (menu bez titulku), ` IccAdvancedSetupDataVar+0x040 `, 1 B\.

Napoveda BIOSu: DMI/PEG Ratio Help

Tovarni hodnota: ` "5:5" `\.

Hodnoty:

 - ` "5:5" ` = 0
 - ` "5:4" ` = 1
 - ` "5:3" ` = 2
 - ` "5:2" ` = 3



*Type:*
null or one of “5:5”, “5:4”, “5:3”, “5:2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dmi-peg-ratio-iccadvancedsetupdatavar-0x041



**DMI/PEG Ratio** (menu bez titulku), ` IccAdvancedSetupDataVar+0x041 `, 1 B\.

Napoveda BIOSu: DMI/PEG Ratio Help

Tovarni hodnota: ` "5:5" `\.

Hodnoty:

 - ` "5:5" ` = 0
 - ` "5:4" ` = 1
 - ` "5:3" ` = 2
 - ` "5:2" ` = 3



*Type:*
null or one of “5:5”, “5:4”, “5:3”, “5:2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dmi-peg-ratio-iccadvancedsetupdatavar-0x042



**DMI/PEG Ratio** (menu bez titulku), ` IccAdvancedSetupDataVar+0x042 `, 1 B\.

Napoveda BIOSu: DMI/PEG Ratio Help

Tovarni hodnota: ` "5:5" `\.

Hodnoty:

 - ` "5:5" ` = 0
 - ` "5:4" ` = 1
 - ` "5:3" ` = 2
 - ` "5:2" ` = 3



*Type:*
null or one of “5:5”, “5:4”, “5:3”, “5:2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dmi-peg-ratio-iccadvancedsetupdatavar-0x043



**DMI/PEG Ratio** (menu bez titulku), ` IccAdvancedSetupDataVar+0x043 `, 1 B\.

Napoveda BIOSu: DMI/PEG Ratio Help

Tovarni hodnota: ` "5:5" `\.

Hodnoty:

 - ` "5:5" ` = 0
 - ` "5:4" ` = 1
 - ` "5:3" ` = 2
 - ` "5:2" ` = 3



*Type:*
null or one of “5:5”, “5:4”, “5:3”, “5:2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dmi-peg-ratio-iccadvancedsetupdatavar-0x044



**DMI/PEG Ratio** (menu bez titulku), ` IccAdvancedSetupDataVar+0x044 `, 1 B\.

Napoveda BIOSu: DMI/PEG Ratio Help

Tovarni hodnota: ` "5:5" `\.

Hodnoty:

 - ` "5:5" ` = 0
 - ` "5:4" ` = 1
 - ` "5:3" ` = 2
 - ` "5:2" ` = 3



*Type:*
null or one of “5:5”, “5:4”, “5:3”, “5:2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dmi-peg-ratio-iccadvancedsetupdatavar-0x045



**DMI/PEG Ratio** (menu bez titulku), ` IccAdvancedSetupDataVar+0x045 `, 1 B\.

Napoveda BIOSu: DMI/PEG Ratio Help

Tovarni hodnota: ` "5:5" `\.

Hodnoty:

 - ` "5:5" ` = 0
 - ` "5:4" ` = 1
 - ` "5:3" ` = 2
 - ` "5:2" ` = 3



*Type:*
null or one of “5:5”, “5:4”, “5:3”, “5:2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dmi-peg-ratio-iccadvancedsetupdatavar-0x046



**DMI/PEG Ratio** (menu bez titulku), ` IccAdvancedSetupDataVar+0x046 `, 1 B\.

Napoveda BIOSu: DMI/PEG Ratio Help

Tovarni hodnota: ` "5:5" `\.

Hodnoty:

 - ` "5:5" ` = 0
 - ` "5:4" ` = 1
 - ` "5:3" ` = 2
 - ` "5:2" ` = 3



*Type:*
null or one of “5:5”, “5:4”, “5:3”, “5:2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dmi-peg-ratio-iccadvancedsetupdatavar-0x047



**DMI/PEG Ratio** (menu bez titulku), ` IccAdvancedSetupDataVar+0x047 `, 1 B\.

Napoveda BIOSu: DMI/PEG Ratio Help

Tovarni hodnota: ` "5:5" `\.

Hodnoty:

 - ` "5:5" ` = 0
 - ` "5:4" ` = 1
 - ` "5:3" ` = 2
 - ` "5:2" ` = 3



*Type:*
null or one of “5:5”, “5:4”, “5:3”, “5:2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dmi-vc1-control



**DMI Vc1 Control** (menu DMI Configuration), ` Setup+0x316 `, 1 B\.

Napoveda BIOSu: Enable or disable DMI Vc1

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dmi-vcm-control



**DMI Vcm Control** (menu DMI Configuration), ` Setup+0x318 `, 1 B\.

Napoveda BIOSu: Enable or disable DMI Vcm

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dmi-vcp-control



**DMI Vcp Control** (menu DMI Configuration), ` Setup+0x317 `, 1 B\.

Napoveda BIOSu: Enable or disable DMI Vcp

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dptf



**DPTF** (menu DPTF Configuration), ` Setup+0x42E `, 1 B\.

Napoveda BIOSu: Enable/Disable Intel Dynamic Platform Thermal Framework

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.driver-option-d



**Driver Option \#%d** (menu Boot), ` DriverOrder+0x000 `, 2 B\.

Napoveda BIOSu: Sets the system driver order

Tovarni hodnota: ` 0 `\.

Hodnoty:

 - ` 0 ` () = 0
 - ` 1 ` () = 1



*Type:*
null or one of 0, 1



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dvmt-pre-allocated



**DVMT Pre-Allocated** (menu Graphics Configuration), ` Setup+0x30E `, 1 B\.

Kolik RAM si integrovana grafika vyhradi napevno pri startu\. (manual str\. 41)

Napoveda BIOSu: Select DVMT 5\.0 Pre-Allocated (Fixed) Graphics Memory size used by the Internal Graphics Device\.

Tovarni hodnota: ` "32M" `\.

Hodnoty:

 - ` "32M" ` = 1
 - ` "64M" ` = 2
 - ` "96M" ` = 3
 - ` "128M" ` = 4
 - ` "160M" ` = 5
 - ` "192M" ` = 6
 - ` "224M" ` = 7
 - ` "256M" ` = 8
 - ` "288M" ` = 9
 - ` "320M" ` = 10
 - ` "352M" ` = 11
 - ` "384M" ` = 12
 - ` "416M" ` = 13
 - ` "448M" ` = 14
 - ` "480M" ` = 15
 - ` "512M" ` = 16
 - ` "1024M" ` = 17



*Type:*
null or one of “32M”, “64M”, “96M”, “128M”, “160M”, “192M”, “224M”, “256M”, “288M”, “320M”, “352M”, “384M”, “416M”, “448M”, “480M”, “512M”, “1024M”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dvmt-total-gfx-mem



**DVMT Total Gfx Mem** (menu Graphics Configuration), ` Setup+0x30F `, 1 B\.

Kolik RAM muze grafika celkem pouzit dynamicky\. (manual str\. 41)

Napoveda BIOSu: Select DVMT5\.0 Total Graphic Memory size used by the Internal Graphics Device\.

Tovarni hodnota: ` "256M" `\.

Hodnoty:

 - ` "128M" ` = 1
 - ` "256M" ` = 2
 - ` "MAX" ` = 3



*Type:*
null or one of “128M”, “256M”, “MAX”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ec-algorithm-selection



**EC Algorithm Selection** (menu PCH-IO Configuration), ` Setup+0x23E `, 1 B\.

Napoveda BIOSu: Count 1 to 10 for Algorithm Selection

Tovarni hodnota: ` 1 `\.



*Type:*
null or integer between 1 and 10 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ec-cs-debug-light



**EC CS Debug Light** (menu Platform Misc Configuration), ` Setup+0x427 `, 1 B\.

Napoveda BIOSu: When EC enters Low Power S0 Idle State, the CAPS LOCK light will be turned on

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ec-guard-band-value



**EC Guard Band Value** (menu PCH-IO Configuration), ` Setup+0x23D `, 1 B\.

Napoveda BIOSu: Count 1 to 20 for a range of 1 watt to 20 watts

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ec-imanager-watchdog-irq



**EC iManager WatchDog IRQ** (menu Embeded Controller Configuration), ` Setup+0x3EF `, 1 B\.

Preruseni, ktere pouziva watchdog v radici EC (iManager)\. (manual str\. 36)

Napoveda BIOSu: Select Irq Number eBrain WatchDog

Tovarni hodnota: ` "IRQ5" `\.

Hodnoty:

 - ` "Disable" ` = 0: bez preruseni
 - ` "IRQ5" ` = 5
 - ` "IRQ7" ` = 7



*Type:*
null or one of “Disable”, “IRQ5”, “IRQ7”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ec-notification



**EC Notification** (menu Platform Misc Configuration), ` Setup+0x426 `, 1 B\.

Napoveda BIOSu: Sends EC notification of Low Power S0 Idle State

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ec-polling-period



**EC Polling Period** (menu PCH-IO Configuration), ` Setup+0x23C `, 1 B\.

Napoveda BIOSu: Count 1 to 255 for a range of 10ms to 2\.55 seconds (1 count = 10ms)

Tovarni hodnota: ` 1 `\.



*Type:*
null or integer between 1 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ec-power-saving-mode



**EC Power Saving Mode** (menu Embeded Controller Configuration), ` Setup+0x3F0 `, 1 B\.

Spotreba desky ve vypnutem stavu\. (manual str\. 36)

Napoveda BIOSu: Select EC Power Saving Mode

Tovarni hodnota: ` "Normal" `\.

Hodnoty:

 - ` "Normal" ` = 0: bezny rezim (napr\. Wake on LAN)
 - ` "Deep Sleep" ` = 1: minimalni spotreba, nektera buzeni nefunguji



*Type:*
null or one of “Normal”, “Deep Sleep”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ec-turbo-control-mode



**EC Turbo Control Mode** (menu PCH-IO Configuration), ` Setup+0x23A `, 1 B\.

Napoveda BIOSu: Enable or disable EC Turbo Control mode

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ec-watch-dog-function



**EC Watch Dog Function** (menu Embeded Controller Configuration), ` Setup+0x3F4 `, 1 B\.

Watchdog v EC, ktery po uplynuti casu restartuje stroj, pokud ho OS neobnovi\. (manual str\. 36)

Napoveda BIOSu: Select Watch Dog timer you needs\.

Tovarni hodnota: ` "Disable" `\.

Hodnoty:

 - ` "Disable" ` = 0: vypnuto
 - ` "30 Seconds" ` = 3
 - ` "60 Seconds" ` = 6
 - ` "90 Seconds" ` = 9
 - ` "120 Seconds" ` = 11
 - ` "150 Seconds" ` = 14
 - ` "180 Seconds" ` = 18
 - ` "210 Seconds" ` = 21
 - ` "240 Seconds" ` = 24



*Type:*
null or one of “Disable”, “30 Seconds”, “60 Seconds”, “90 Seconds”, “120 Seconds”, “150 Seconds”, “180 Seconds”, “210 Seconds”, “240 Seconds”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ecc-support



**ECC Support** (menu Memory Configuration), ` Setup+0x328 `, 1 B\.

Napoveda BIOSu: Enable or disable DDR Ecc Support

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.eeti-touch-panel



**EETI Touch Panel** (menu LPSS Configuration), ` Setup+0x255 `, 1 B\.

Napoveda BIOSu: Enables/Disables the EETI Touch Panel

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ehci-hand-off



**EHCI Hand-off** (menu USB Configuration), ` UsbSupport+0x002 `, 1 B\.

BIOS preda radic EHCI OS i bez jeho zadosti (obezlicka pro OS bez podpory)\. (manual str\. 35)

Napoveda BIOSu: This is a workaround for OSes without EHCI hand-off support\. The EHCI ownership change should be claimed by EHCI driver\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.eist



**EIST** (menu CPU Configuration), ` Setup+0x049 `, 1 B\.

Enhanced Intel SpeedStep: OS meni frekvenci a napeti CPU podle zateze\.

Napoveda BIOSu: Enable/Disable Intel SpeedStep

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.elantech-touchpad



**Elantech TouchPad** (menu LPSS Configuration), ` Setup+0x252 `, 1 B\.

Napoveda BIOSu: Enables/Disables the Elantech TouchPad

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.elantech-touchpanel



**Elantech TouchPanel** (menu LPSS Configuration), ` Setup+0x251 `, 1 B\.

Napoveda BIOSu: Enables/Disables the Elantech TouchPanel

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.energy-performance



**Energy Performance** (menu CPU Configuration), ` Setup+0x06C `, 1 B\.

Napoveda BIOSu: Optimize between performance and power savings\.

Tovarni hodnota: ` "Performance" `\.

Hodnoty:

 - ` "Performance" ` = 0
 - ` "Balanced Performance" ` = 7
 - ` "Balanced Energy" ` = 11
 - ` "Energy Efficient" ` = 15



*Type:*
null or one of “Performance”, “Balanced Performance”, “Balanced Energy”, “Energy Efficient”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.energy-scale-fact



**Energy Scale Fact** (menu Dram Power Meter), ` Setup+0x358 `, 1 B\.

Napoveda BIOSu: Range \[7;0]= \[7\.3;931\.3]] in pJ\.

Tovarni hodnota: ` 4 `\.



*Type:*
null or integer between 0 and 7 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.enh-interleave-support



**Enh Interleave Support** (menu Memory Configuration), ` Setup+0x33F `, 1 B\.

Napoveda BIOSu: Enable or disable Enhanced Interleave support\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.enhanced-c1-state



**Enhanced C1 state** (menu CPU Configuration), ` Setup+0x058 `, 1 B\.

Napoveda BIOSu: Enhanced C1 state

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.enter-intel-r-at-suspend-mode



**Enter Intel® AT Suspend Mode** (menu Intel® Anti-Theft Technology Configuration), ` Setup+0x3CF `, 1 B\.

Napoveda BIOSu: Request that platform enter Intel® AT Suspend Mode

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.entry-after



**Entry After** (menu Intel® Rapid Start Technology), ` Setup+0x3B6 `, 2 B\.

Napoveda BIOSu: Enable RTC wake timer at S3 entry\. Value range from 0(Immediately) to 120 minutes\.

Tovarni hodnota: ` 10 `\.



*Type:*
null or integer between 0 and 120 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.entry-on-s3-critical-battery-wake



**Entry on S3 Critical Battery Wake** (menu bez titulku), ` Setup+0x3B8 `, 1 B\.

Napoveda BIOSu: RapidStart invocation upon critical battery wake\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.entry-on-s3-rtc-wake



**Entry on S3 RTC Wake** (menu Intel® Rapid Start Technology), ` Setup+0x3B5 `, 1 B\.

Napoveda BIOSu: RapidStart invocation upon S3 RTC wake\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.error-target



**Error Target** (menu NB PCIe Configuration), ` Setup+0x2D0 `, 2 B\.

Napoveda BIOSu: The margin search error target value \[1…65535]\.

Tovarni hodnota: ` 1 `\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.execute-disable-bit



**Execute Disable Bit** (menu CPU Configuration), ` Setup+0x034 `, 1 B\.

Ochrana stranek proti spusteni kodu (NX/XD)\. (manual str\. 30)

Napoveda BIOSu: XD can prevent certain classes of malicious buffer overflow attacks when combined with a supporting OS (Windows Server 2003 SP1, Windows XP SP2, SuSE Linux 9\.2, RedHat Enterprise 3 Update 3\.)

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.exhaust-fan-device



**Exhaust Fan Device** (menu DPTF Configuration), ` Setup+0x448 `, 1 B\.

Napoveda BIOSu: Enable/Disable Exhaust Fan Thermal Device\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.extended-synch



**Extended Synch** (menu PCI Express Settings), ` Setup+0x00B `, 1 B\.

Prodlouzena synchronizace linky (delsi trenovaci sekvence, pro mereni)\. (manual str\. 26)

Napoveda BIOSu: If ENABLED allows generation of Extended Synchronization patterns\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.extended-tag



**Extended Tag** (menu PCI Express Settings), ` Setup+0x006 `, 1 B\.

Povoli 8bitove znacky transakci, tj\. vic soubeznych pozadavku\. (manual str\. 26)

Napoveda BIOSu: If ENABLED allows Device to use 8-bit Tag field as a requester\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.extern-therm-status



**Extern Therm Status** (menu Memory Thermal Reporting), ` Setup+0x34F `, 1 B\.

Napoveda BIOSu: Enable: The value from EXTTS is used, Disabled: Pcode ignores the EXTTS\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.external-sata-0x1e7



**External SATA** (menu SATA Configuration), ` Setup+0x1E7 `, 1 B\.

Oznaci port jako externi eSATA\. (manual str\. 31)

Napoveda BIOSu: External SATA Support\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.external-sata-0x1e8



**External SATA** (menu SATA Configuration), ` Setup+0x1E8 `, 1 B\.

Oznaci port jako externi eSATA\. (manual str\. 31)

Napoveda BIOSu: External SATA Support\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.external-sata-0x1e9



**External SATA** (menu SATA Configuration), ` Setup+0x1E9 `, 1 B\.

Oznaci port jako externi eSATA\. (manual str\. 31)

Napoveda BIOSu: External SATA Support\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.external-sata-0x1ea



**External SATA** (menu SATA Configuration), ` Setup+0x1EA `, 1 B\.

Oznaci port jako externi eSATA\. (manual str\. 31)

Napoveda BIOSu: External SATA Support\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.external-sata-0x1eb



**External SATA** (menu SATA Configuration), ` Setup+0x1EB `, 1 B\.

Oznaci port jako externi eSATA\. (manual str\. 31)

Napoveda BIOSu: External SATA Support\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.external-sata-0x1ec



**External SATA** (menu SATA Configuration), ` Setup+0x1EC `, 1 B\.

Oznaci port jako externi eSATA\. (manual str\. 31)

Napoveda BIOSu: External SATA Support\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.extra-bus-reserved-pci-express-root-port-1



**Extra Bus Reserved** (menu PCI Express Root Port 1), ` Setup+0x15C `, 1 B\.

Napoveda BIOSu: Extra Bus Reserved (0-7) for bridges behind this Root Bridge\.

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 7 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.extra-bus-reserved-pci-express-root-port-2



**Extra Bus Reserved** (menu PCI Express Root Port 2), ` Setup+0x15D `, 1 B\.

Napoveda BIOSu: Extra Bus Reserved (0-7) for bridges behind this Root Bridge\.

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 7 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.extra-bus-reserved-pci-express-root-port-3



**Extra Bus Reserved** (menu PCI Express Root Port 3), ` Setup+0x15E `, 1 B\.

Napoveda BIOSu: Extra Bus Reserved (0-7) for bridges behind this Root Bridge\.

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 7 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.extra-bus-reserved-pci-express-root-port-4



**Extra Bus Reserved** (menu PCI Express Root Port 4), ` Setup+0x15F `, 1 B\.

Napoveda BIOSu: Extra Bus Reserved (0-7) for bridges behind this Root Bridge\.

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 7 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.extra-bus-reserved-pci-express-root-port-5



**Extra Bus Reserved** (menu PCI Express Root Port 5), ` Setup+0x160 `, 1 B\.

Napoveda BIOSu: Extra Bus Reserved (0-7) for bridges behind this Root Bridge\.

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 7 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.extra-bus-reserved-pci-express-root-port-6



**Extra Bus Reserved** (menu PCI Express Root Port 6), ` Setup+0x161 `, 1 B\.

Napoveda BIOSu: Extra Bus Reserved (0-7) for bridges behind this Root Bridge\.

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 7 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.extra-bus-reserved-pci-express-root-port-7



**Extra Bus Reserved** (menu PCI Express Root Port 7), ` Setup+0x162 `, 1 B\.

Napoveda BIOSu: Extra Bus Reserved (0-7) for bridges behind this Root Bridge\.

Tovarni hodnota: ` 7 `\.



*Type:*
null or integer between 0 and 7 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.extra-bus-reserved-pci-express-root-port-8



**Extra Bus Reserved** (menu PCI Express Root Port 8), ` Setup+0x163 `, 1 B\.

Napoveda BIOSu: Extra Bus Reserved (0-7) for bridges behind this Root Bridge\.

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 7 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.extts-via-ts-on-board



**EXTTS\# via TS-on-Board** (menu Memory Thermal Configuration), ` Setup+0x348 `, 1 B\.

Napoveda BIOSu: Enable or disable routing TS-on-Board’s ALERT\# and THERM\# to EXTTS\# pins on the PCH\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.extts-via-ts-on-dimm



**EXTTS\# via TS-on-DIMM** (menu Memory Thermal Configuration), ` Setup+0x349 `, 1 B\.

Napoveda BIOSu: Enable or disable routing TS-on-DIMM’s ALERT\# to EXTTS\# pin on the PCH\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fan1-device



**FAN1 Device** (menu DPTF Configuration), ` Setup+0x45E `, 1 B\.

Napoveda BIOSu: Enable the Fan1 device\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fan2-device



**FAN2 Device** (menu DPTF Configuration), ` Setup+0x45F `, 1 B\.

Napoveda BIOSu: Enable the Fan2 device\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fast-boot



**Fast Boot** (menu Boot), ` Setup+0x019 `, 1 B\.

Rychly start: inicializuji se jen zarizeni nutna pro spusteni vybrane volby\.

Napoveda BIOSu: Enables or disables boot with initialization of a minimal set of devices required to launch active boot option\. Has no effect for BBS boot options\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fast-boot-test-mode



**Fast Boot Test Mode** (menu bez titulku), ` Setup+0x01F `, 1 B\.

Napoveda BIOSu: Attempt to boot with \\EFI\\Dp\\BootX64\.efi when fastboot enabled\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fastspeed-scl-high-0x260



**FastSpeed SCL High** (menu LPSS Configuration), ` Setup+0x260 `, 2 B\.

Napoveda BIOSu: FastSpeed SCL High

Tovarni hodnota: ` 72 `\.



*Type:*
null or integer between 6 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fastspeed-scl-high-0x278



**FastSpeed SCL High** (menu LPSS Configuration), ` Setup+0x278 `, 2 B\.

Napoveda BIOSu: FastSpeed SCL High

Tovarni hodnota: ` 72 `\.



*Type:*
null or integer between 6 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fastspeed-scl-hold-0x264



**FastSpeed SCL Hold** (menu LPSS Configuration), ` Setup+0x264 `, 2 B\.

Napoveda BIOSu: FastSpeed SCL Hold

Tovarni hodnota: ` 9 `\.



*Type:*
null or integer between 1 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fastspeed-scl-hold-0x27c



**FastSpeed SCL Hold** (menu LPSS Configuration), ` Setup+0x27C `, 2 B\.

Napoveda BIOSu: FastSpeed SCL Hold

Tovarni hodnota: ` 9 `\.



*Type:*
null or integer between 1 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fastspeed-scl-low-0x262



**FastSpeed SCL Low** (menu LPSS Configuration), ` Setup+0x262 `, 2 B\.

Napoveda BIOSu: FastSpeed SCL Low

Tovarni hodnota: ` 160 `\.



*Type:*
null or integer between 8 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fastspeed-scl-low-0x27a



**FastSpeed SCL Low** (menu LPSS Configuration), ` Setup+0x27A `, 2 B\.

Napoveda BIOSu: FastSpeed SCL Low

Tovarni hodnota: ` 160 `\.



*Type:*
null or integer between 8 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fastspeedplus-scl-high-0x266

**FastSpeedPlus SCL High** (menu LPSS Configuration), ` Setup+0x266 `, 2 B\.

Napoveda BIOSu: FastSpeedPlus SCL High

Tovarni hodnota: ` 29 `\.



*Type:*
null or integer between 6 and 65525 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fastspeedplus-scl-high-0x27e



**FastSpeedPlus SCL High** (menu LPSS Configuration), ` Setup+0x27E `, 2 B\.

Napoveda BIOSu: FastSpeedPlus SCL High

Tovarni hodnota: ` 29 `\.



*Type:*
null or integer between 6 and 65525 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fastspeedplus-scl-hold-0x26a



**FastSpeedPlus SCL Hold** (menu LPSS Configuration), ` Setup+0x26A `, 2 B\.

Napoveda BIOSu: FastSpeedPlus SCL Hold

Tovarni hodnota: ` 5 `\.



*Type:*
null or integer between 1 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fastspeedplus-scl-hold-0x282



**FastSpeedPlus SCL Hold** (menu LPSS Configuration), ` Setup+0x282 `, 2 B\.

Napoveda BIOSu: FastSpeedPlus SCL Hold

Tovarni hodnota: ` 5 `\.



*Type:*
null or integer between 1 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fastspeedplus-scl-low-0x268



**FastSpeedPlus SCL Low** (menu LPSS Configuration), ` Setup+0x268 `, 2 B\.

Napoveda BIOSu: FastSpeedPlus SCL Low

Tovarni hodnota: ` 50 `\.



*Type:*
null or integer between 8 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fastspeedplus-scl-low-0x280



**FastSpeedPlus SCL Low** (menu LPSS Configuration), ` Setup+0x280 `, 2 B\.

Napoveda BIOSu: FastSpeedPlus SCL Low

Tovarni hodnota: ` 50 `\.



*Type:*
null or integer between 8 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.favor-timing-magin



**Favor Timing Magin** (menu NB PCIe Configuration), ` Setup+0x2CF `, 1 B\.

Napoveda BIOSu: If enabled, preset search should pick Timing Margin in case of a tie with Voltage Margin\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fer-pci-express-root-port-1



**FER** (menu PCI Express Root Port 1), ` Setup+0x0B4 `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Device Fatal Error Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fer-pci-express-root-port-2



**FER** (menu PCI Express Root Port 2), ` Setup+0x0B5 `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Device Fatal Error Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fer-pci-express-root-port-3



**FER** (menu PCI Express Root Port 3), ` Setup+0x0B6 `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Device Fatal Error Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fer-pci-express-root-port-4



**FER** (menu PCI Express Root Port 4), ` Setup+0x0B7 `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Device Fatal Error Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fer-pci-express-root-port-5



**FER** (menu PCI Express Root Port 5), ` Setup+0x0B8 `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Device Fatal Error Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fer-pci-express-root-port-6



**FER** (menu PCI Express Root Port 6), ` Setup+0x0B9 `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Device Fatal Error Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fer-pci-express-root-port-7



**FER** (menu PCI Express Root Port 7), ` Setup+0x0BA `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Device Fatal Error Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fer-pci-express-root-port-8



**FER** (menu PCI Express Root Port 8), ` Setup+0x0BB `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Device Fatal Error Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.flow-control-0x477



**Flow Control** (menu bez titulku), ` Setup+0x477 `, 1 B\.

Rizeni toku dat na seriove konzoli\.

Napoveda BIOSu: Flow control can prevent data loss from buffer overflow\. When sending data, if the receiving buffers are full, a ‘stop’ signal can be sent to stop the data flow\. Once the buffers are empty, a ‘start’ signal can be sent to re-start the flow\. Hardware flow control uses two wires to send start/stop signals\.

Tovarni hodnota: ` "None" `\.

Hodnoty:

 - ` "None" ` = 0: zadne
 - ` "Hardware RTS/CTS" ` = 1: hardwarove



*Type:*
null or one of “None”, “Hardware RTS/CTS”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.flow-control-com0



**Flow Control** (menu COM0), ` Setup+0x476 `, 1 B\.

Rizeni toku dat na seriove konzoli\.

Napoveda BIOSu: Flow control can prevent data loss from buffer overflow\. When sending data, if the receiving buffers are full, a ‘stop’ signal can be sent to stop the data flow\. Once the buffers are empty, a ‘start’ signal can be sent to re-start the flow\. Hardware flow control uses two wires to send start/stop signals\.

Tovarni hodnota: ` "None" `\.

Hodnoty:

 - ` "None" ` = 0: zadne
 - ` "Hardware RTS/CTS" ` = 1: hardwarove



*Type:*
null or one of “None”, “Hardware RTS/CTS”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.flow-control-console-redirection-settings



**Flow Control** (menu Console Redirection Settings), ` Setup+0x48E `, 1 B\.

Rizeni toku dat na seriove konzoli\.

Napoveda BIOSu: Flow control can prevent data loss from buffer overflow\. When sending data, if the receiving buffers are full, a ‘stop’ signal can be sent to stop the data flow\. Once the buffers are empty, a ‘start’ signal can be sent to re-start the flow\. Hardware flow control uses two wires to send start/stop signals\.

Tovarni hodnota: ` "None" `\.

Hodnoty:

 - ` "None" ` = 0: zadne
 - ` "Hardware RTS/CTS" ` = 1: hardwarove
 - ` "Software Xon/Xoff" ` = 2



*Type:*
null or one of “None”, “Hardware RTS/CTS”, “Software Xon/Xoff”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.force-cold-reset



**Force Cold Reset** (menu bez titulku), ` Setup+0x32A `, 1 B\.

Napoveda BIOSu: Force cold reset or choose MRC cold reset mode, when cold boot is required during MRC execution\. Note: If ME 5\.0MB is present, Force cold reset is required!

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ftpm-switch-selection



**fTPM Switch Selection** (menu PCH-FW Configuration), ` Setup+0x3CA `, 1 B\.

Napoveda BIOSu: Selects the desired fTPM solution to be used\.

Tovarni hodnota: ` "GPDMA Work-Around" `\.

Hodnoty:

 - ` "GPDMA Work-Around" ` = 0
 - ` "MSFT QFE Solution" ` = 1



*Type:*
null or one of “GPDMA Work-Around”, “MSFT QFE Solution”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gatea20-active



**GateA20 Active** (menu CSM16 Parameters), ` Setup+0x3B3 `, 1 B\.

Napoveda BIOSu: UPON REQUEST - GA20 can be disabled using BIOS services\. ALWAYS - do not allow disabling GA20; this option is useful when any RT code is executed above 1MB\.

Tovarni hodnota: ` "Upon Request" `\.

Hodnoty:

 - ` "Upon Request" ` = 0
 - ` "Always" ` = 1



*Type:*
null or one of “Upon Request”, “Always”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gdxc-support



**GDXC Support** (menu Memory Configuration), ` Setup+0x3AE `, 1 B\.

Napoveda BIOSu: Enable or disable GDXC

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-hint-lane-0



**Gen3 End point Hint Lane 0** (menu PEG Gen3 Endpoint Hint Value each Lane), ` Setup+0x2F4 `, 1 B\.

Napoveda BIOSu: Lane 0 End point Hint value for Gen3 Equalization\.

Tovarni hodnota: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-hint-lane-1



**Gen3 End point Hint Lane 1** (menu PEG Gen3 Endpoint Hint Value each Lane), ` Setup+0x2F5 `, 1 B\.

Napoveda BIOSu: Lane 1 End point Hint value for Gen3 Equalization\.

Tovarni hodnota: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-hint-lane-10



**Gen3 End point Hint Lane 10** (menu PEG Gen3 Endpoint Hint Value each Lane), ` Setup+0x2FE `, 1 B\.

Napoveda BIOSu: Lane 10 End point Hint value for Gen3 Equalization\.

Tovarni hodnota: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-hint-lane-11



**Gen3 End point Hint Lane 11** (menu PEG Gen3 Endpoint Hint Value each Lane), ` Setup+0x2FF `, 1 B\.

Napoveda BIOSu: Lane 11 End point Hint value for Gen3 Equalization\.

Tovarni hodnota: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-hint-lane-12



**Gen3 End point Hint Lane 12** (menu PEG Gen3 Endpoint Hint Value each Lane), ` Setup+0x300 `, 1 B\.

Napoveda BIOSu: Lane 12 End point Hint value for Gen3 Equalization\.

Tovarni hodnota: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-hint-lane-13



**Gen3 End point Hint Lane 13** (menu PEG Gen3 Endpoint Hint Value each Lane), ` Setup+0x301 `, 1 B\.

Napoveda BIOSu: Lane 13 End point Hint value for Gen3 Equalization\.

Tovarni hodnota: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-hint-lane-14



**Gen3 End point Hint Lane 14** (menu PEG Gen3 Endpoint Hint Value each Lane), ` Setup+0x302 `, 1 B\.

Napoveda BIOSu: Lane 14 End point Hint value for Gen3 Equalization\.

Tovarni hodnota: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-hint-lane-15



**Gen3 End point Hint Lane 15** (menu PEG Gen3 Endpoint Hint Value each Lane), ` Setup+0x303 `, 1 B\.

Napoveda BIOSu: Lane 15 End point Hint value for Gen3 Equalization\.

Tovarni hodnota: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-hint-lane-2



**Gen3 End point Hint Lane 2** (menu PEG Gen3 Endpoint Hint Value each Lane), ` Setup+0x2F6 `, 1 B\.

Napoveda BIOSu: Lane 2 End point Hint value for Gen3 Equalization\.

Tovarni hodnota: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-hint-lane-3



**Gen3 End point Hint Lane 3** (menu PEG Gen3 Endpoint Hint Value each Lane), ` Setup+0x2F7 `, 1 B\.

Napoveda BIOSu: Lane 3 End point Hint value for Gen3 Equalization\.

Tovarni hodnota: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-hint-lane-4



**Gen3 End point Hint Lane 4** (menu PEG Gen3 Endpoint Hint Value each Lane), ` Setup+0x2F8 `, 1 B\.

Napoveda BIOSu: Lane 4 End point Hint value for Gen3 Equalization\.

Tovarni hodnota: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-hint-lane-5



**Gen3 End point Hint Lane 5** (menu PEG Gen3 Endpoint Hint Value each Lane), ` Setup+0x2F9 `, 1 B\.

Napoveda BIOSu: Lane 5 End point Hint value for Gen3 Equalization\.

Tovarni hodnota: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-hint-lane-6



**Gen3 End point Hint Lane 6** (menu PEG Gen3 Endpoint Hint Value each Lane), ` Setup+0x2FA `, 1 B\.

Napoveda BIOSu: Lane 6 End point Hint value for Gen3 Equalization\.

Tovarni hodnota: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-hint-lane-7



**Gen3 End point Hint Lane 7** (menu PEG Gen3 Endpoint Hint Value each Lane), ` Setup+0x2FB `, 1 B\.

Napoveda BIOSu: Lane 7 End point Hint value for Gen3 Equalization\.

Tovarni hodnota: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-hint-lane-8



**Gen3 End point Hint Lane 8** (menu PEG Gen3 Endpoint Hint Value each Lane), ` Setup+0x2FC `, 1 B\.

Napoveda BIOSu: Lane 8 End point Hint value for Gen3 Equalization\.

Tovarni hodnota: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-hint-lane-9



**Gen3 End point Hint Lane 9** (menu PEG Gen3 Endpoint Hint Value each Lane), ` Setup+0x2FD `, 1 B\.

Napoveda BIOSu: Lane 9 End point Hint value for Gen3 Equalization\.

Tovarni hodnota: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-0



**Gen3 End point Preset Lane 0** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2E4 `, 1 B\.

Napoveda BIOSu: Lane 0 End point preset value for Gen3 Equalization\.

Tovarni hodnota: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-1



**Gen3 End point Preset Lane 1** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2E5 `, 1 B\.

Napoveda BIOSu: Lane 1 End point preset value for Gen3 Equalization\.

Tovarni hodnota: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-10



**Gen3 End point Preset Lane 10** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2EE `, 1 B\.

Napoveda BIOSu: Lane 10 End point preset value for Gen3 Equalization\.

Tovarni hodnota: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-11



**Gen3 End point Preset Lane 11** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2EF `, 1 B\.

Napoveda BIOSu: Lane 11 End point preset value for Gen3 Equalization\.

Tovarni hodnota: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-12



**Gen3 End point Preset Lane 12** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2F0 `, 1 B\.

Napoveda BIOSu: Lane 12 End point preset value for Gen3 Equalization\.

Tovarni hodnota: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-13



**Gen3 End point Preset Lane 13** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2F1 `, 1 B\.

Napoveda BIOSu: Lane 13 End point preset value for Gen3 Equalization\.

Tovarni hodnota: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-14



**Gen3 End point Preset Lane 14** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2F2 `, 1 B\.

Napoveda BIOSu: Lane 14 End point preset value for Gen3 Equalization\.

Tovarni hodnota: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-15



**Gen3 End point Preset Lane 15** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2F3 `, 1 B\.

Napoveda BIOSu: Lane 15 End point preset value for Gen3 Equalization\.

Tovarni hodnota: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-2



**Gen3 End point Preset Lane 2** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2E6 `, 1 B\.

Napoveda BIOSu: Lane 2 End point preset value for Gen3 Equalization\.

Tovarni hodnota: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-3



**Gen3 End point Preset Lane 3** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2E7 `, 1 B\.

Napoveda BIOSu: Lane 3 Endpoint preset value for Gen3 Equalization\.

Tovarni hodnota: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-4



**Gen3 End point Preset Lane 4** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2E8 `, 1 B\.

Napoveda BIOSu: Lane 4 End point preset value for Gen3 Equalization\.

Tovarni hodnota: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-5



**Gen3 End point Preset Lane 5** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2E9 `, 1 B\.

Napoveda BIOSu: Lane 5 End point preset value for Gen3 Equalization\.

Tovarni hodnota: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-6



**Gen3 End point Preset Lane 6** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2EA `, 1 B\.

Napoveda BIOSu: Lane 6 End point preset value for Gen3 Equalization\.

Tovarni hodnota: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-7



**Gen3 End point Preset Lane 7** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2EB `, 1 B\.

Napoveda BIOSu: Lane 7 End point preset value for Gen3 Equalization\.

Tovarni hodnota: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-8



**Gen3 End point Preset Lane 8** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2EC `, 1 B\.

Napoveda BIOSu: Lane 8 End point preset value for Gen3 Equalization\.

Tovarni hodnota: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-9



**Gen3 End point Preset Lane 9** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2ED `, 1 B\.

Napoveda BIOSu: Lane 9 End point preset value for Gen3 Equalization\.

Tovarni hodnota: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-eq-phase-2



**Gen3 Eq Phase 2** (menu NB PCIe Configuration), ` Setup+0x2C6 `, 1 B\.

Napoveda BIOSu: Perform PEG Gen3 Equalization Phase 2

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1
 - ` "Auto" ` = 2



*Type:*
null or one of “Disabled”, “Enabled”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-eq-preset-search



**Gen3 Eq Preset Search** (menu NB PCIe Configuration), ` Setup+0x2C7 `, 1 B\.

Napoveda BIOSu: Perform PEG Gen3 Preset Search algorithm, on IVB C0 and Later\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-root-port-preset-lane-0



**Gen3 Root Port Preset Lane 0** (menu PEG Gen3 Root Port Preset Value for each Lane), ` Setup+0x2D4 `, 1 B\.

Napoveda BIOSu: Lane 0 Root port preset value for Gen3 Equalization\.

Tovarni hodnota: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-root-port-preset-lane-1



**Gen3 Root Port Preset Lane 1** (menu PEG Gen3 Root Port Preset Value for each Lane), ` Setup+0x2D5 `, 1 B\.

Napoveda BIOSu: Lane 1 Root port preset value for Gen3 Equalization\.

Tovarni hodnota: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-root-port-preset-lane-10



**Gen3 Root Port Preset Lane 10** (menu PEG Gen3 Root Port Preset Value for each Lane), ` Setup+0x2DE `, 1 B\.

Napoveda BIOSu: Lane 10 Root port preset value for Gen3 Equalization\.

Tovarni hodnota: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-root-port-preset-lane-11



**Gen3 Root Port Preset Lane 11** (menu PEG Gen3 Root Port Preset Value for each Lane), ` Setup+0x2DF `, 1 B\.

Napoveda BIOSu: Lane 11 Root port preset value for Gen3 Equalization\.

Tovarni hodnota: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-root-port-preset-lane-12



**Gen3 Root Port Preset Lane 12** (menu PEG Gen3 Root Port Preset Value for each Lane), ` Setup+0x2E0 `, 1 B\.

Napoveda BIOSu: Lane 12 Root port preset value for Gen3 Equalization\.

Tovarni hodnota: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-root-port-preset-lane-13



**Gen3 Root Port Preset Lane 13** (menu PEG Gen3 Root Port Preset Value for each Lane), ` Setup+0x2E1 `, 1 B\.

Napoveda BIOSu: Lane 13 Root port preset value for Gen3 Equalization\.

Tovarni hodnota: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-root-port-preset-lane-14



**Gen3 Root Port Preset Lane 14** (menu PEG Gen3 Root Port Preset Value for each Lane), ` Setup+0x2E2 `, 1 B\.

Napoveda BIOSu: Lane 14 Root port preset value for Gen3 Equalization\.

Tovarni hodnota: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-root-port-preset-lane-15



**Gen3 Root Port Preset Lane 15** (menu PEG Gen3 Root Port Preset Value for each Lane), ` Setup+0x2E3 `, 1 B\.

Napoveda BIOSu: Lane 15 Root port preset value for Gen3 Equalization\.

Tovarni hodnota: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-root-port-preset-lane-2



**Gen3 Root Port Preset Lane 2** (menu PEG Gen3 Root Port Preset Value for each Lane), ` Setup+0x2D6 `, 1 B\.

Napoveda BIOSu: Lane 2 Root port preset value for Gen3 Equalization\.

Tovarni hodnota: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-root-port-preset-lane-3



**Gen3 Root Port Preset Lane 3** (menu PEG Gen3 Root Port Preset Value for each Lane), ` Setup+0x2D7 `, 1 B\.

Napoveda BIOSu: Lane 3 Root port preset value for Gen3 Equalization\.

Tovarni hodnota: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-root-port-preset-lane-4



**Gen3 Root Port Preset Lane 4** (menu PEG Gen3 Root Port Preset Value for each Lane), ` Setup+0x2D8 `, 1 B\.

Napoveda BIOSu: Lane 4 Root port preset value for Gen3 Equalization\.

Tovarni hodnota: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-root-port-preset-lane-5



**Gen3 Root Port Preset Lane 5** (menu PEG Gen3 Root Port Preset Value for each Lane), ` Setup+0x2D9 `, 1 B\.

Napoveda BIOSu: Lane 5 Root port preset value for Gen3 Equalization\.

Tovarni hodnota: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-root-port-preset-lane-6



**Gen3 Root Port Preset Lane 6** (menu PEG Gen3 Root Port Preset Value for each Lane), ` Setup+0x2DA `, 1 B\.

Napoveda BIOSu: Lane 6 Root port preset value for Gen3 Equalization\.

Tovarni hodnota: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-root-port-preset-lane-7



**Gen3 Root Port Preset Lane 7** (menu PEG Gen3 Root Port Preset Value for each Lane), ` Setup+0x2DB `, 1 B\.

Napoveda BIOSu: Lane 7 Root port preset value for Gen3 Equalization\.

Tovarni hodnota: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-root-port-preset-lane-8



**Gen3 Root Port Preset Lane 8** (menu PEG Gen3 Root Port Preset Value for each Lane), ` Setup+0x2DC `, 1 B\.

Napoveda BIOSu: Lane 8 Root port preset value for Gen3 Equalization\.

Tovarni hodnota: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-root-port-preset-lane-9



**Gen3 Root Port Preset Lane 9** (menu PEG Gen3 Root Port Preset Value for each Lane), ` Setup+0x2DD `, 1 B\.

Napoveda BIOSu: Lane 9 Root port preset value for Gen3 Equalization\.

Tovarni hodnota: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gfx-low-power-mode



**Gfx Low Power Mode** (menu Graphics Configuration), ` Setup+0x2B3 `, 1 B\.

Napoveda BIOSu: This option is applicable for SFF only\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gp27-wake-from-deepsx



**GP27 Wake From DeepSx** (menu PCH-IO Configuration), ` Setup+0x087 `, 1 B\.

Napoveda BIOSu: Wake from DeepSx by the assertion of GP27 pin\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gpio-lock



**GPIO Lock** (menu BIOS Security Configuration), ` Setup+0x092 `, 1 B\.

Napoveda BIOSu: Enable or disable GPIO lockdown\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.graphics-turbo-imon-current



**Graphics Turbo IMON Current** (menu Graphics Configuration), ` Setup+0x324 `, 1 B\.

Proudovy limit pro turbo integrovane grafiky\. (manual str\. 41)

Napoveda BIOSu: Graphics turbo IMON current values supported (14-31)

Tovarni hodnota: ` 31 `\.



*Type:*
null or integer between 14 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gt-overclocking-frequency



**GT OverClocking Frequency** (menu GT - Power Management Control), ` Setup+0x2AB `, 1 B\.

Napoveda BIOSu: Overclocked RP0 Frequency (MLC Clk) in multiples of 50 MHz

Tovarni hodnota: ` 22 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gt-overclocking-support



**GT OverClocking Support** (menu GT - Power Management Control), ` Setup+0x2AA `, 1 B\.

Napoveda BIOSu: Enable or disable GT OverClocking Support

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gt-overclocking-voltage



**GT OverClocking Voltage** (menu GT - Power Management Control), ` Setup+0x2AC `, 1 B\.

Napoveda BIOSu: Extra voltage needed above the original RP0 voltage - The unit is 1/256 volt

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gtt-size



**GTT Size** (menu bez titulku), ` Setup+0x2B7 `, 1 B\.

Napoveda BIOSu: Select the GTT Size

Tovarni hodnota: ` "2MB" `\.

Hodnoty:

 - ` "1MB" ` = 1
 - ` "2MB" ` = 2



*Type:*
null or one of “1MB”, “2MB”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hardware-prefetcher



**Hardware Prefetcher** (menu CPU Configuration), ` Setup+0x045 `, 1 B\.

Procesor sam prednacita data z pameti do cache\. (manual str\. 30)

Napoveda BIOSu: Enable the Mid Level Cache (L2) streamer prefetcher\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hdd-unlock



**HDD Unlock** (menu Software Feature Mask Configuration), ` Setup+0x219 `, 1 B\.

Napoveda BIOSu: If enabled, indicates that the HDD password unlock in the OS is enabled\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.high-precision-timer



**High Precision Timer** (menu bez titulku), ` Setup+0x19C `, 1 B\.

Napoveda BIOSu: Enable or Disable the High Precision Event Timer\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-budget-ch0-dimm0



**Hot Budget Ch0 Dimm0** (menu Memory Thermal Reporting), ` Setup+0x372 `, 1 B\.

Napoveda BIOSu: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Tovarni hodnota: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-budget-ch0-dimm1



**Hot Budget Ch0 Dimm1** (menu Memory Thermal Reporting), ` Setup+0x373 `, 1 B\.

Napoveda BIOSu: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Tovarni hodnota: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-budget-ch1-dimm0



**Hot Budget Ch1 Dimm0** (menu Memory Thermal Reporting), ` Setup+0x374 `, 1 B\.

Napoveda BIOSu: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Tovarni hodnota: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-budget-ch1-dimm1



**Hot Budget Ch1 Dimm1** (menu Memory Thermal Reporting), ` Setup+0x375 `, 1 B\.

Napoveda BIOSu: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Tovarni hodnota: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-plug-0x1e1



**Hot Plug** (menu SATA Configuration), ` Setup+0x1E1 `, 1 B\.

Port hlasi OS podporu vymeny disku za chodu (pro vymenny disk v saknu)\. (manual str\. 31)

Napoveda BIOSu: Designates this port as Hot Pluggable\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-plug-0x1e2



**Hot Plug** (menu SATA Configuration), ` Setup+0x1E2 `, 1 B\.

Port hlasi OS podporu vymeny disku za chodu (pro vymenny disk v saknu)\. (manual str\. 31)

Napoveda BIOSu: Designates this port as Hot Pluggable\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-plug-0x1e3



**Hot Plug** (menu SATA Configuration), ` Setup+0x1E3 `, 1 B\.

Port hlasi OS podporu vymeny disku za chodu (pro vymenny disk v saknu)\. (manual str\. 31)

Napoveda BIOSu: Designates this port as Hot Pluggable\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-plug-0x1e4



**Hot Plug** (menu SATA Configuration), ` Setup+0x1E4 `, 1 B\.

Port hlasi OS podporu vymeny disku za chodu (pro vymenny disk v saknu)\. (manual str\. 31)

Napoveda BIOSu: Designates this port as Hot Pluggable\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-plug-0x1e5



**Hot Plug** (menu SATA Configuration), ` Setup+0x1E5 `, 1 B\.

Port hlasi OS podporu vymeny disku za chodu (pro vymenny disk v saknu)\. (manual str\. 31)

Napoveda BIOSu: Designates this port as Hot Pluggable\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-plug-0x1e6



**Hot Plug** (menu SATA Configuration), ` Setup+0x1E6 `, 1 B\.

Port hlasi OS podporu vymeny disku za chodu (pro vymenny disk v saknu)\. (manual str\. 31)

Napoveda BIOSu: Designates this port as Hot Pluggable\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-plug-pci-express-root-port-1



**Hot Plug** (menu PCI Express Root Port 1), ` Setup+0x104 `, 1 B\.

Vymena karty za chodu na korenovem portu PCIe 1\. (manual str\. 45)

Napoveda BIOSu: Enable or disable PCI Express Hot Plug\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-plug-pci-express-root-port-2



**Hot Plug** (menu PCI Express Root Port 2), ` Setup+0x105 `, 1 B\.

Vymena karty za chodu na korenovem portu PCIe 2\. (manual str\. 45)

Napoveda BIOSu: Enable or disable PCI Express Hot Plug\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-plug-pci-express-root-port-3



**Hot Plug** (menu PCI Express Root Port 3), ` Setup+0x106 `, 1 B\.

Vymena karty za chodu na korenovem portu PCIe 3\. (manual str\. 45)

Napoveda BIOSu: Enable or disable PCI Express Hot Plug\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-plug-pci-express-root-port-4



**Hot Plug** (menu PCI Express Root Port 4), ` Setup+0x107 `, 1 B\.

Vymena karty za chodu na korenovem portu PCIe 4\. (manual str\. 45)

Napoveda BIOSu: Enable or disable PCI Express Hot Plug\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-plug-pci-express-root-port-5



**Hot Plug** (menu PCI Express Root Port 5), ` Setup+0x108 `, 1 B\.

Vymena karty za chodu na korenovem portu PCIe 5\. (manual str\. 45)

Napoveda BIOSu: Enable or disable PCI Express Hot Plug\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-plug-pci-express-root-port-6



**Hot Plug** (menu PCI Express Root Port 6), ` Setup+0x109 `, 1 B\.

Vymena karty za chodu na korenovem portu PCIe 6\. (manual str\. 45)

Napoveda BIOSu: Enable or disable PCI Express Hot Plug\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-plug-pci-express-root-port-7



**Hot Plug** (menu PCI Express Root Port 7), ` Setup+0x10A `, 1 B\.

Vymena karty za chodu na korenovem portu PCIe 7\. (manual str\. 45)

Napoveda BIOSu: Enable or disable PCI Express Hot Plug\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-plug-pci-express-root-port-8

**Hot Plug** (menu PCI Express Root Port 8), ` Setup+0x10B `, 1 B\.

Vymena karty za chodu na korenovem portu PCIe 8\. (manual str\. 45)

Napoveda BIOSu: Enable or disable PCI Express Hot Plug\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-thermal-trip-point-0x433



**Hot Thermal Trip Point** (menu DPTF Configuration), ` Setup+0x433 `, 1 B\.

Napoveda BIOSu: This value controls the temperature of the ACPI Hot Thermal Trip Point\.

Tovarni hodnota: ` "95 C" `\.

Hodnoty:

 - ` "15 C" ` = 15
 - ` "23 C" ` = 23
 - ` "31 C" ` = 31
 - ` "39 C" ` = 39
 - ` "47 C" ` = 47
 - ` "55 C" ` = 55
 - ` "63 C" ` = 63
 - ` "71 C" ` = 71
 - ` "79 C" ` = 79
 - ` "87 C" ` = 87
 - ` "95 C" ` = 95
 - ` "103 C" ` = 103
 - ` "111 C" ` = 111
 - ` "119 C" ` = 119
 - ` "Disabled" ` = 127



*Type:*
null or one of “15 C”, “23 C”, “31 C”, “39 C”, “47 C”, “55 C”, “63 C”, “71 C”, “79 C”, “87 C”, “95 C”, “103 C”, “111 C”, “119 C”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-thermal-trip-point-0x438



**Hot Thermal Trip Point** (menu DPTF Configuration), ` Setup+0x438 `, 1 B\.

Napoveda BIOSu: This value controls the temperature of the ACPI Hot Thermal Trip Point\.

Tovarni hodnota: ` "95 C" `\.

Hodnoty:

 - ` "15 C" ` = 15
 - ` "23 C" ` = 23
 - ` "31 C" ` = 31
 - ` "39 C" ` = 39
 - ` "47 C" ` = 47
 - ` "55 C" ` = 55
 - ` "63 C" ` = 63
 - ` "71 C" ` = 71
 - ` "79 C" ` = 79
 - ` "87 C" ` = 87
 - ` "95 C" ` = 95
 - ` "103 C" ` = 103
 - ` "111 C" ` = 111
 - ` "119 C" ` = 119
 - ` "Disabled" ` = 127



*Type:*
null or one of “15 C”, “23 C”, “31 C”, “39 C”, “47 C”, “55 C”, “63 C”, “71 C”, “79 C”, “87 C”, “95 C”, “103 C”, “111 C”, “119 C”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-thermal-trip-point-0x43d



**Hot Thermal Trip Point** (menu DPTF Configuration), ` Setup+0x43D `, 1 B\.

Napoveda BIOSu: This value controls the temperature of the ACPI Hot Thermal Trip Point\.

Tovarni hodnota: ` "95 C" `\.

Hodnoty:

 - ` "15 C" ` = 15
 - ` "23 C" ` = 23
 - ` "31 C" ` = 31
 - ` "39 C" ` = 39
 - ` "47 C" ` = 47
 - ` "55 C" ` = 55
 - ` "63 C" ` = 63
 - ` "71 C" ` = 71
 - ` "79 C" ` = 79
 - ` "87 C" ` = 87
 - ` "95 C" ` = 95
 - ` "103 C" ` = 103
 - ` "111 C" ` = 111
 - ` "119 C" ` = 119
 - ` "Disabled" ` = 127



*Type:*
null or one of “15 C”, “23 C”, “31 C”, “39 C”, “47 C”, “55 C”, “63 C”, “71 C”, “79 C”, “87 C”, “95 C”, “103 C”, “111 C”, “119 C”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-thermal-trip-point-0x442



**Hot Thermal Trip Point** (menu DPTF Configuration), ` Setup+0x442 `, 1 B\.

Napoveda BIOSu: This value controls the temperature of the ACPI Hot Thermal Trip Point\.

Tovarni hodnota: ` "95 C" `\.

Hodnoty:

 - ` "15 C" ` = 15
 - ` "23 C" ` = 23
 - ` "31 C" ` = 31
 - ` "39 C" ` = 39
 - ` "47 C" ` = 47
 - ` "55 C" ` = 55
 - ` "63 C" ` = 63
 - ` "71 C" ` = 71
 - ` "79 C" ` = 79
 - ` "87 C" ` = 87
 - ` "95 C" ` = 95
 - ` "103 C" ` = 103
 - ` "111 C" ` = 111
 - ` "119 C" ` = 119
 - ` "Disabled" ` = 127



*Type:*
null or one of “15 C”, “23 C”, “31 C”, “39 C”, “47 C”, “55 C”, “63 C”, “71 C”, “79 C”, “87 C”, “95 C”, “103 C”, “111 C”, “119 C”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-thermal-trip-point-0x447



**Hot Thermal Trip Point** (menu DPTF Configuration), ` Setup+0x447 `, 1 B\.

Napoveda BIOSu: This value controls the temperature of the ACPI Hot Thermal Trip Point\.

Tovarni hodnota: ` "95 C" `\.

Hodnoty:

 - ` "15 C" ` = 15
 - ` "23 C" ` = 23
 - ` "31 C" ` = 31
 - ` "39 C" ` = 39
 - ` "47 C" ` = 47
 - ` "55 C" ` = 55
 - ` "63 C" ` = 63
 - ` "71 C" ` = 71
 - ` "79 C" ` = 79
 - ` "87 C" ` = 87
 - ` "95 C" ` = 95
 - ` "103 C" ` = 103
 - ` "111 C" ` = 111
 - ` "119 C" ` = 119
 - ` "Disabled" ` = 127



*Type:*
null or one of “15 C”, “23 C”, “31 C”, “39 C”, “47 C”, “55 C”, “63 C”, “71 C”, “79 C”, “87 C”, “95 C”, “103 C”, “111 C”, “119 C”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-thermal-trip-point-0x44c



**Hot Thermal Trip Point** (menu DPTF Configuration), ` Setup+0x44C `, 1 B\.

Napoveda BIOSu: This value controls the temperature of the ACPI Hot Thermal Trip Point\.

Tovarni hodnota: ` "95 C" `\.

Hodnoty:

 - ` "15 C" ` = 15
 - ` "23 C" ` = 23
 - ` "31 C" ` = 31
 - ` "39 C" ` = 39
 - ` "47 C" ` = 47
 - ` "55 C" ` = 55
 - ` "63 C" ` = 63
 - ` "71 C" ` = 71
 - ` "79 C" ` = 79
 - ` "87 C" ` = 87
 - ` "95 C" ` = 95
 - ` "103 C" ` = 103
 - ` "111 C" ` = 111
 - ` "119 C" ` = 119
 - ` "Disabled" ` = 127



*Type:*
null or one of “15 C”, “23 C”, “31 C”, “39 C”, “47 C”, “55 C”, “63 C”, “71 C”, “79 C”, “87 C”, “95 C”, “103 C”, “111 C”, “119 C”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-thermal-trip-point-0x451



**Hot Thermal Trip Point** (menu DPTF Configuration), ` Setup+0x451 `, 1 B\.

Napoveda BIOSu: This value controls the temperature of the ACPI Hot Thermal Trip Point\.

Tovarni hodnota: ` "95 C" `\.

Hodnoty:

 - ` "15 C" ` = 15
 - ` "23 C" ` = 23
 - ` "31 C" ` = 31
 - ` "39 C" ` = 39
 - ` "47 C" ` = 47
 - ` "55 C" ` = 55
 - ` "63 C" ` = 63
 - ` "71 C" ` = 71
 - ` "79 C" ` = 79
 - ` "87 C" ` = 87
 - ` "95 C" ` = 95
 - ` "103 C" ` = 103
 - ` "111 C" ` = 111
 - ` "119 C" ` = 119
 - ` "Disabled" ` = 127



*Type:*
null or one of “15 C”, “23 C”, “31 C”, “39 C”, “47 C”, “55 C”, “63 C”, “71 C”, “79 C”, “87 C”, “95 C”, “103 C”, “111 C”, “119 C”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-threshold-ch0-dimm0



**Hot Threshold Ch0 Dimm0** (menu Memory Thermal Reporting), ` Setup+0x36A `, 1 B\.

Napoveda BIOSu: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Tovarni hodnota: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-threshold-ch0-dimm1



**Hot Threshold Ch0 Dimm1** (menu Memory Thermal Reporting), ` Setup+0x36B `, 1 B\.

Napoveda BIOSu: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Tovarni hodnota: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-threshold-ch1-dimm0



**Hot Threshold Ch1 Dimm0** (menu Memory Thermal Reporting), ` Setup+0x36C `, 1 B\.

Napoveda BIOSu: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Tovarni hodnota: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-threshold-ch1-dimm1



**Hot Threshold Ch1 Dimm1** (menu Memory Thermal Reporting), ` Setup+0x36D `, 1 B\.

Napoveda BIOSu: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Tovarni hodnota: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hybrid-hard-disk-support



**Hybrid Hard Disk Support** (menu Intel® Rapid Start Technology), ` Setup+0x3C0 `, 1 B\.

Napoveda BIOSu: Hybrid Hard Disk Support

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hybrid-power-boost



**Hybrid Power Boost** (menu PCH-IO Configuration), ` Setup+0x23F `, 1 B\.

Napoveda BIOSu: Option to turn off the system charger hybrid mode on Slim River\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hyper-threading



**Hyper-threading** (menu CPU Configuration), ` Setup+0x035 `, 1 B\.

Intel Hyper-Threading: dve vlakna na jadro\. (manual str\. 30)

Napoveda BIOSu: Enabled for Windows XP and Linux (OS optimized for Hyper-Threading Technology) and Disabled for other OS (OS not optimized for Hyper-Threading Technology)\. When Disabled only one thread per enabled core is enabled\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.i2c0-controller-lpss-configuration



**I2C0 Controller** (menu LPSS Configuration), ` Setup+0x243 `, 1 B\.

Napoveda BIOSu: Enables/Disables the LPSS Controller

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.i2c0-controller-platform-misc-configuration



**I2C0 Controller** (menu Platform Misc Configuration), ` Setup+0x40B `, 2 B\.

Napoveda BIOSu: Delay in _PS0 I2C0 Controller after VR Ramp delay has elapsed\.

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 1000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.i2c0-sensor-hub



**I2C0 Sensor Hub** (menu Platform Misc Configuration), ` Setup+0x41A `, 1 B\.

Napoveda BIOSu: Enable RTD3 support for I2C0 Sensor Hub

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.i2c1-controller-lpss-configuration



**I2C1 Controller** (menu LPSS Configuration), ` Setup+0x244 `, 1 B\.

Napoveda BIOSu: Enables/Disables the LPSS Controller

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.i2c1-controller-platform-misc-configuration



**I2C1 Controller** (menu Platform Misc Configuration), ` Setup+0x40F `, 2 B\.

Napoveda BIOSu: Delay in _PS0 I2C1 Controller after VR Ramp delay has elapsed\.

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 1000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.icc-locks-after-eop



**ICC Locks After EOP** (menu Enabled), ` Setup+0x495 `, 1 B\.

Napoveda BIOSu: Lock ICC register After EOP\.

Tovarni hodnota: ` "All UnLocked" `\.

Hodnoty:

 - ` "Default" ` = 3
 - ` "All Locked" ` = 4
 - ` "All UnLocked" ` = 5



*Type:*
null or one of “Default”, “All Locked”, “All UnLocked”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.icc-profile



**ICC Profile** (menu Enabled), ` Setup+0x497 `, 1 B\.

Napoveda BIOSu: Choose clock profile

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 7 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.idle-energy-ch0dimm0



**Idle Energy Ch0Dimm0** (menu Dram Power Meter), ` Setup+0x377 `, 1 B\.

Napoveda BIOSu: Idle Energy Consumed for 1 clk w/dimm idle/cke on, range\[63;0]\.

Tovarni hodnota: ` 10 `\.



*Type:*
null or integer between 0 and 63 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.idle-energy-ch0dimm1



**Idle Energy Ch0Dimm1** (menu Dram Power Meter), ` Setup+0x376 `, 1 B\.

Napoveda BIOSu: Idle Energy Consumed for 1 clk w/dimm idle/cke on, range\[63;0]\.

Tovarni hodnota: ` 10 `\.



*Type:*
null or integer between 0 and 63 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.idle-energy-ch1dimm0



**Idle Energy Ch1Dimm0** (menu Dram Power Meter), ` Setup+0x381 `, 1 B\.

Napoveda BIOSu: Idle Energy Consumed for 1 clk w/dimm idle/cke on, range\[63;0]\.

Tovarni hodnota: ` 10 `\.



*Type:*
null or integer between 0 and 63 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.idle-energy-ch1dimm1



**Idle Energy Ch1Dimm1** (menu Dram Power Meter), ` Setup+0x380 `, 1 B\.

Napoveda BIOSu: Idle Energy Consumed for 1 clk w/dimm idle/cke on, range\[63;0]\.

Tovarni hodnota: ` 10 `\.



*Type:*
null or integer between 0 and 63 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.igfx-fource-disable-support



**IGfx Fource Disable Support** (menu bez titulku), ` Setup+0x2A7 `, 1 B\.

Napoveda BIOSu: Enable/Disable IGfx Fource Disable Support\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.igpu-digital-port-b-mode



**iGPU Digital Port B Mode** (menu bez titulku), ` Setup+0x325 `, 1 B\.

Napoveda BIOSu: Select mode for iGPU Digital Port B\.

Tovarni hodnota: ` "Port is fully muxed with dGPU" `\.

Hodnoty:

 - ` "Port is fully muxed with dGPU" ` = 0
 - ` "Port is not muxed with dGPU" ` = 1
 - ` "Port supports HPD only" ` = 2



*Type:*
null or one of “Port is fully muxed with dGPU”, “Port is not muxed with dGPU”, “Port supports HPD only”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.igpu-digital-port-c-mode



**iGPU Digital Port C Mode** (menu bez titulku), ` Setup+0x326 `, 1 B\.

Napoveda BIOSu: Select mode for iGPU Digital Port C\.

Tovarni hodnota: ` "Port is fully muxed with dGPU" `\.

Hodnoty:

 - ` "Port is fully muxed with dGPU" ` = 0
 - ` "Port is not muxed with dGPU" ` = 1
 - ` "Port supports HPD only" ` = 2



*Type:*
null or one of “Port is fully muxed with dGPU”, “Port is not muxed with dGPU”, “Port supports HPD only”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.igpu-digital-port-d-mode



**iGPU Digital Port D Mode** (menu bez titulku), ` Setup+0x327 `, 1 B\.

Napoveda BIOSu: Select mode for iGPU Digital Port D\.

Tovarni hodnota: ` "Port is fully muxed with dGPU" `\.

Hodnoty:

 - ` "Port is fully muxed with dGPU" ` = 0
 - ` "Port is not muxed with dGPU" ` = 1
 - ` "Port supports HPD only" ` = 2



*Type:*
null or one of “Port is fully muxed with dGPU”, “Port is not muxed with dGPU”, “Port supports HPD only”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.igpu-port-configuration



**iGPU Port Configuration** (menu bez titulku), ` Setup+0x322 `, 1 B\.

Napoveda BIOSu: Select to enable or disable iGPU ports

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.info-error-message



**Info Error Message** (menu Info Report Configuration), ` Setup+0x3E8 `, 1 B\.

Napoveda BIOSu: Info Error Message Support Enabled/Disabled

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.int19-trap-response



**INT19 Trap Response** (menu CSM16 Parameters), ` Setup+0x3B1 `, 1 B\.

Napoveda BIOSu: BIOS reaction on INT19 trapping by Option ROM: IMMEDIATE - execute the trap right away; POSTPONED - execute the trap during legacy boot\.

Tovarni hodnota: ` "Immediate" `\.

Hodnoty:

 - ` "Postponed" ` = 0
 - ` "Immediate" ` = 1



*Type:*
null or one of “Postponed”, “Immediate”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.intel-bluetooth-0x258



**Intel BlueTooth** (menu LPSS Configuration), ` Setup+0x258 `, 1 B\.

Napoveda BIOSu: Enables/Disables the Intel BlueTooth

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.intel-bluetooth-0x259



**Intel BlueTooth** (menu LPSS Configuration), ` Setup+0x259 `, 1 B\.

Napoveda BIOSu: Enables/Disables the Intel BlueTooth

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.intel-r-anti-theft-technology



**Intel® Anti-Theft Technology** (menu Intel® Anti-Theft Technology Configuration), ` Setup+0x3CE `, 1 B\.

Napoveda BIOSu: Enable/Disable Intel® AT in BIOS for testing only\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.intel-r-rapid-start-technology



**Intel® Rapid Start Technology** (menu Intel® Rapid Start Technology), ` Setup+0x3B4 `, 1 B\.

Intel Rapid Start: z uspani S3 po case presune obsah RAM na SSD oddil a vypne se\. Vyzaduje specialni oddil\. (manual str\. 32)

Napoveda BIOSu: Enable or disable Intel® Rapid Start Technology\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.intel-rapid-recovery-technology



**Intel Rapid Recovery Technology** (menu Software Feature Mask Configuration), ` Setup+0x217 `, 1 B\.

Napoveda BIOSu: Enable or disable Intel Rapid Recovery Technology\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.intel-txt-lt-support



**Intel TXT(LT) Support** (menu CPU Configuration), ` Setup+0x062 `, 1 B\.

Napoveda BIOSu: Enables or Disables Intel® TXT(LT) support\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.intel-virtualization-technology



**Intel Virtualization Technology** (menu CPU Configuration), ` Setup+0x039 `, 1 B\.

Hardwarova virtualizace Intel VT-x (nutna pro KVM apod\.)\. (manual str\. 30)

Napoveda BIOSu: When enabled, a VMM can utilize the additional hardware capabilities provided by Vanderpool Technology

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.internal-graphics



**Internal Graphics** (menu Graphics Configuration), ` Setup+0x323 `, 1 B\.

Integrovana grafika Intel HD\. (manual str\. 41)

Napoveda BIOSu: Keep IGD enabled based on the setup options\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto
 - ` "Auto" ` = 2: dle pritomnosti jine karty



*Type:*
null or one of “Disabled”, “Enabled”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.io-voltage-select-0x24c



**IO Voltage Select** (menu LPSS Configuration), ` Setup+0x24C `, 1 B\.

Napoveda BIOSu: Select 1\.8v or 3\.3v for the controller\.

Tovarni hodnota: ` "1.8V" `\.

Hodnoty:

 - ` "3.3V" ` = 0
 - ` "1.8V" ` = 1



*Type:*
null or one of “3\.3V”, “1\.8V”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.io-voltage-select-0x24d



**IO Voltage Select** (menu LPSS Configuration), ` Setup+0x24D `, 1 B\.

Napoveda BIOSu: Select 1\.8v or 3\.3v for the controller\.

Tovarni hodnota: ` "3.3V" `\.

Hodnoty:

 - ` "3.3V" ` = 0
 - ` "1.8V" ` = 1



*Type:*
null or one of “3\.3V”, “1\.8V”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.iout-offset



**IOUT OFFSET** (menu CPU Configuration), ` Setup+0x06E `, 2 B\.

Napoveda BIOSu: VR IOUT OFFSET configuration, range 0 ~ 625

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 625 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.iout-offset-sign



**IOUT OFFSET Sign** (menu CPU Configuration), ` Setup+0x072 `, 1 B\.

Napoveda BIOSu: 0 positive offset\. 1 negative offset\.

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 1 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.iout-slope



**IOUT SLOPE** (menu CPU Configuration), ` Setup+0x070 `, 2 B\.

Napoveda BIOSu: VR IOUT SLOPE configuration, range 0 ~ 1023

Tovarni hodnota: ` 512 `\.



*Type:*
null or integer between 0 and 1023 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.irrt-only-on-esata



**IRRT Only on eSATA** (menu Software Feature Mask Configuration), ` Setup+0x21B `, 1 B\.

Napoveda BIOSu: If enabled, then only IRRT volumes can span internal and eSATA drives\. If disabled, then any RAID volume can span internal and eSATA drives\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.isct-notification-control



**ISCT Notification Control** (menu Intel® Smart Connect Technology), ` Setup+0x3FA `, 1 B\.

Napoveda BIOSu: Enable/Disable ISCT Notification Control

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.isct-rf-kill-switch-type



**ISCT RF Kill Switch Type** (menu Intel® Smart Connect Technology), ` Setup+0x3FD `, 1 B\.

Napoveda BIOSu: Software/Hardware ISCT RF Kill Switch Type

Tovarni hodnota: ` "Software" `\.

Hodnoty:

 - ` "Software" ` = 0
 - ` "Hardware" ` = 1



*Type:*
null or one of “Software”, “Hardware”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.isct-support



**ISCT Support** (menu Intel® Smart Connect Technology), ` Setup+0x3F9 `, 1 B\.

Napoveda BIOSu: Enable/Disable ISCT Support

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.isct-timer-selection



**ISCT Timer Selection** (menu Intel® Smart Connect Technology), ` Setup+0x3FE `, 1 B\.

Napoveda BIOSu: EC Timer/RTC Timer ISCT Timer Selection

Tovarni hodnota: ` "EC Timer" `\.

Hodnoty:

 - ` "EC Timer" ` = 0
 - ` "RTC Timer" ` = 1



*Type:*
null or one of “EC Timer”, “RTC Timer”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.isct-wlan-power-control



**ISCT WLAN Power Control** (menu Intel® Smart Connect Technology), ` Setup+0x3FB `, 1 B\.

Napoveda BIOSu: Enable/Disable ISCT WLAN Power Control

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.isct-wwan-power-control



**ISCT WWAN Power Control** (menu Intel® Smart Connect Technology), ` Setup+0x3FC `, 1 B\.

Napoveda BIOSu: Enable/Disable ISCT WWAN Power Control

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.l1-substates-pci-express-root-port-1



**L1 Substates** (menu PCI Express Root Port 1), ` Setup+0x0F4 `, 1 B\.

Napoveda BIOSu: PCI Express L1 Substates settings\.

Tovarni hodnota: ` "L1.1 & L1.2" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "L1.1" ` = 1
 - ` "L1.2" ` = 2
 - ` "L1.1 & L1.2" ` = 3



*Type:*
null or one of “Disabled”, “L1\.1”, “L1\.2”, “L1\.1 \& L1\.2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.l1-substates-pci-express-root-port-2



**L1 Substates** (menu PCI Express Root Port 2), ` Setup+0x0F5 `, 1 B\.

Napoveda BIOSu: PCI Express L1 Substates settings\.

Tovarni hodnota: ` "L1.1 & L1.2" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "L1.1" ` = 1
 - ` "L1.2" ` = 2
 - ` "L1.1 & L1.2" ` = 3



*Type:*
null or one of “Disabled”, “L1\.1”, “L1\.2”, “L1\.1 \& L1\.2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.l1-substates-pci-express-root-port-3



**L1 Substates** (menu PCI Express Root Port 3), ` Setup+0x0F6 `, 1 B\.

Napoveda BIOSu: PCI Express L1 Substates settings\.

Tovarni hodnota: ` "L1.1 & L1.2" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "L1.1" ` = 1
 - ` "L1.2" ` = 2
 - ` "L1.1 & L1.2" ` = 3



*Type:*
null or one of “Disabled”, “L1\.1”, “L1\.2”, “L1\.1 \& L1\.2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.l1-substates-pci-express-root-port-4



**L1 Substates** (menu PCI Express Root Port 4), ` Setup+0x0F7 `, 1 B\.

Napoveda BIOSu: PCI Express L1 Substates settings\.

Tovarni hodnota: ` "L1.1 & L1.2" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "L1.1" ` = 1
 - ` "L1.2" ` = 2
 - ` "L1.1 & L1.2" ` = 3



*Type:*
null or one of “Disabled”, “L1\.1”, “L1\.2”, “L1\.1 \& L1\.2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.l1-substates-pci-express-root-port-5



**L1 Substates** (menu PCI Express Root Port 5), ` Setup+0x0F8 `, 1 B\.

Napoveda BIOSu: PCI Express L1 Substates settings\.

Tovarni hodnota: ` "L1.1 & L1.2" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "L1.1" ` = 1
 - ` "L1.2" ` = 2
 - ` "L1.1 & L1.2" ` = 3



*Type:*
null or one of “Disabled”, “L1\.1”, “L1\.2”, “L1\.1 \& L1\.2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.l1-substates-pci-express-root-port-6



**L1 Substates** (menu PCI Express Root Port 6), ` Setup+0x0F9 `, 1 B\.

Napoveda BIOSu: PCI Express L1 Substates settings\.

Tovarni hodnota: ` "L1.1 & L1.2" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "L1.1" ` = 1
 - ` "L1.2" ` = 2
 - ` "L1.1 & L1.2" ` = 3



*Type:*
null or one of “Disabled”, “L1\.1”, “L1\.2”, “L1\.1 \& L1\.2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.l1-substates-pci-express-root-port-7



**L1 Substates** (menu PCI Express Root Port 7), ` Setup+0x0FA `, 1 B\.

Napoveda BIOSu: PCI Express L1 Substates settings\.

Tovarni hodnota: ` "L1.1 & L1.2" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "L1.1" ` = 1
 - ` "L1.2" ` = 2
 - ` "L1.1 & L1.2" ` = 3



*Type:*
null or one of “Disabled”, “L1\.1”, “L1\.2”, “L1\.1 \& L1\.2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.l1-substates-pci-express-root-port-8



**L1 Substates** (menu PCI Express Root Port 8), ` Setup+0x0FB `, 1 B\.

Napoveda BIOSu: PCI Express L1 Substates settings\.

Tovarni hodnota: ` "L1.1 & L1.2" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "L1.1" ` = 1
 - ` "L1.2" ` = 2
 - ` "L1.1 & L1.2" ` = 3



*Type:*
null or one of “Disabled”, “L1\.1”, “L1\.2”, “L1\.1 \& L1\.2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.laketiny-feature



**LakeTiny Feature** (menu CPU Configuration), ` Setup+0x06D `, 1 B\.

Napoveda BIOSu: Enable/Disable LakeTiny for C state configuration

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.lan1-controller



**LAN1 Controller** (menu PCH-IO Configuration), ` Setup+0x07E `, 1 B\.

Sitovy radic LAN1 (Intel I218)\. (manual str\. 44)

Napoveda BIOSu: Enable or disable LAN1\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.lan1-pxe-rom



**LAN1 PXE Rom** (menu PCH-IO Configuration), ` Setup+0x07F `, 1 B\.

Bootovaci PXE ROM pro LAN1 (sitovy start)\. (manual str\. 44)

Napoveda BIOSu: Enable or disable LAN1 PXE Rom\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.lan2-controller



**LAN2 Controller** (menu PCH-IO Configuration), ` Setup+0x09F `, 1 B\.

Sitovy radic LAN2 (Intel I210)\. (manual str\. 44)

Napoveda BIOSu: Enable or disable LAN2\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.lan2-pxe-rom



**LAN2 PXE Rom** (menu PCH-IO Configuration), ` Setup+0x083 `, 1 B\.

Bootovaci PXE ROM pro LAN2 (sitovy start)\. (manual str\. 44)

Napoveda BIOSu: Enable or disable LAN2 PXE Rom\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.launch-csm



**Launch CSM** (menu CSM parameters), ` Setup+0x468 `, 1 B\.

Modul kompatibility CSM pro start starych (legacy) OS a ROM\. (manual str\. 48)

Napoveda BIOSu: This option controls if CSM will be launched

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.launch-pxe-oprom-policy



**Launch PXE OpROM policy** (menu CSM parameters), ` Setup+0x46A `, 1 B\.

Ktera ROM sitoveho startu se spusti\.

Napoveda BIOSu: Controls the execution of UEFI and Legacy PXE OpROM

Tovarni hodnota: ` "Legacy only" `\.

Hodnoty:

 - ` "Do not launch" ` = 0: zadna
 - ` "UEFI only" ` = 1: jen UEFI
 - ` "Legacy only" ` = 2: jen legacy



*Type:*
null or one of “Do not launch”, “UEFI only”, “Legacy only”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.launch-storage-oprom-policy



**Launch Storage OpROM policy** (menu CSM parameters), ` Setup+0x46B `, 1 B\.

Ktera ROM diskovych radicu se spusti\.

Napoveda BIOSu: Controls the execution of UEFI and Legacy Storage OpROM

Tovarni hodnota: ` "Legacy only" `\.

Hodnoty:

 - ` "Do not launch" ` = 0: zadna
 - ` "UEFI only" ` = 1: jen UEFI
 - ` "Legacy only" ` = 2: jen legacy



*Type:*
null or one of “Do not launch”, “UEFI only”, “Legacy only”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.launch-video-oprom-policy



**Launch Video OpROM policy** (menu CSM parameters), ` Setup+0x46C `, 1 B\.

Napoveda BIOSu: Controls the execution of UEFI and Legacy Video OpROM

Tovarni hodnota: ` "Legacy only" `\.

Hodnoty:

 - ` "Do not launch" ` = 0
 - ` "UEFI only" ` = 1
 - ` "Legacy only" ` = 2



*Type:*
null or one of “Do not launch”, “UEFI only”, “Legacy only”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.lcd-panel-type



**LCD Panel Type** (menu LCD Control), ` Setup+0x2A4 `, 1 B\.

Rozliseni pripojeneho panelu LVDS\. VBIOS Default = nastaveni z video BIOSu\. (manual str\. 42)

Napoveda BIOSu: Select LCD panel used by Internal Graphics Device by selecting the appropriate setup item\.

Tovarni hodnota: ` "VBIOS Default" `\.

Hodnoty:

 - ` "VBIOS Default" ` = 0
 - ` "640x480       LVDS" ` = 1
 - ` "800x600       LVDS" ` = 2
 - ` "1024x768      LVDS1" ` = 3
 - ` "1280x1024     LVDS" ` = 4
 - ` "1400x1050(RB) LVDS1" ` = 5
 - ` "1400x1050     LVDS2" ` = 6
 - ` "1600x1200     LVDS" ` = 7
 - ` "1366x768      LVDS" ` = 8
 - ` "1680x1050     LVDS" ` = 9
 - ` "1920x1200     LVDS" ` = 10
 - ` "1440x900      LVDS" ` = 11
 - ` "1600x900      LVDS" ` = 12
 - ` "1024x768      LVDS2" ` = 13
 - ` "1280x800      LVDS" ` = 14
 - ` "1920x1080     LVDS" ` = 15
 - ` "2048x1536     LVDS" ` = 16



*Type:*
null or one of “VBIOS Default”, “640x480       LVDS”, “800x600       LVDS”, “1024x768      LVDS1”, “1280x1024     LVDS”, “1400x1050(RB) LVDS1”, “1400x1050     LVDS2”, “1600x1200     LVDS”, “1366x768      LVDS”, “1680x1050     LVDS”, “1920x1200     LVDS”, “1440x900      LVDS”, “1600x900      LVDS”, “1024x768      LVDS2”, “1280x800      LVDS”, “1920x1080     LVDS”, “2048x1536     LVDS”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.led-locate



**LED Locate** (menu Software Feature Mask Configuration), ` Setup+0x21A `, 1 B\.

Napoveda BIOSu: If enabled, indicates that the LED/SGPIO hardware is attached and ping to locate feature is enabled on the OS\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.legacy-os-redirection-resolution-0x485



**Legacy OS Redirection Resolution** (menu bez titulku), ` Setup+0x485 `, 1 B\.

Napoveda BIOSu: On Legacy OS, the Number of Rows and Columns supported redirection

Tovarni hodnota: ` "80x24" `\.

Hodnoty:

 - ` "80x24" ` = 0
 - ` "80x25" ` = 1



*Type:*
null or one of “80x24”, “80x25”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.legacy-os-redirection-resolution-com0



**Legacy OS Redirection Resolution** (menu COM0), ` Setup+0x484 `, 1 B\.

Napoveda BIOSu: On Legacy OS, the Number of Rows and Columns supported redirection

Tovarni hodnota: ` "80x24" `\.

Hodnoty:

 - ` "80x24" ` = 0
 - ` "80x25" ` = 1



*Type:*
null or one of “80x24”, “80x25”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.legacy-usb-support



**Legacy USB Support** (menu USB Configuration), ` UsbSupport+0x001 `, 1 B\.

Obsluha USB klavesnice a disku v BIOSu a v DOSu\. (manual str\. 35)

Napoveda BIOSu: Enables Legacy USB support\. AUTO option disables legacy support if no USB devices are connected\. DISABLE option will keep USB devices available only for EFI applications\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Enabled" ` = 0: zapnuto
 - ` "Disabled" ` = 1: vypnuto; USB jen pro EFI aplikace
 - ` "Auto" ` = 2: vypne se, kdyz neni zadne USB zarizeni



*Type:*
null or one of “Enabled”, “Disabled”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.limit-cpuid-maximum



**Limit CPUID Maximum** (menu CPU Configuration), ` Setup+0x038 `, 1 B\.

Omezi nejvyssi hodnotu CPUID kvuli starym OS (napr\. Windows NT)\. Pro moderni OS vypnout\. (manual str\. 30)

Napoveda BIOSu: Disabled for Windows XP

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.link-training-retry



**Link Training Retry** (menu PCI Express Settings), ` Setup+0x00C `, 1 B\.

Kolikrat BIOS zkusi znovu natrenovat linku, kdyz se nepodari\. (manual str\. 26)

Napoveda BIOSu: Defines number of Retry Attempts software will take to retrain the link if previous training attempt was unsuccessful\.

Tovarni hodnota: ` "5" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "2" ` = 2
 - ` "3" ` = 3
 - ` "5" ` = 5



*Type:*
null or one of “Disabled”, “2”, “3”, “5”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.link-training-timeout-us



**Link Training Timeout (uS)** (menu PCI Express Settings), ` Setup+0x00D `, 2 B\.

Jak dlouho (mikrosekundy) BIOS ceka pred kontrolou, zda se linka natrenovala\. (manual str\. 26)

Napoveda BIOSu: Defines number of Microseconds software will wait before polling ‘Link Training’ bit in Link Status register\. Value range from 10 to 10000 uS\.

Tovarni hodnota: ` 100 `\.



*Type:*
null or integer between 10 and 10000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.lock-legacy-resources



**Lock Legacy Resources** (menu ACPI Settings), ` Setup+0x014 `, 1 B\.

Zamkne prostredky (IO/IRQ) starych zarizeni, aby je OS nepresouval\. (manual str\. 27)

Napoveda BIOSu: Enables or Disables Lock of Legacy Resources

Tovarni hodnota: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.lock-thermal-management-registers



**Lock Thermal Management Registers** (menu Memory Thermal Reporting), ` Setup+0x356 `, 1 B\.

Napoveda BIOSu: Enable or disable Lock several PCU registers related to DDR power Thermal Management\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.low-power-idle-sata-constraint



**Low Power Idle SATA Constraint** (menu Platform Misc Configuration), ` Setup+0x424 `, 2 B\.

Napoveda BIOSu: Select lower power idle constraint: None, Ports or Controller

Tovarni hodnota: ` "No Constraint" `\.

Hodnoty:

 - ` "No Constraint" ` = 0
 - ` "SATA Ports" ` = 1
 - ` "SATA Controller" ` = 2



*Type:*
null or one of “No Constraint”, “SATA Ports”, “SATA Controller”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.lpddr-thermal-sensor



**LPDDR Thermal Sensor** (menu Memory Power and Thermal Throttling), ` Setup+0x355 `, 1 B\.

Napoveda BIOSu: When enabled, MC uses MR4 to read LPDDR thermal sensors\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.lpm



**LPM** (menu DPTF Configuration), ` Setup+0x45C `, 1 B\.

Napoveda BIOSu: Enable/Disable Intel Low Power Mode

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.lpss-interrupt-mode



**LPSS Interrupt Mode** (menu LPSS Configuration), ` Setup+0x24B `, 1 B\.

Napoveda BIOSu: Configure all LPSS Controllers in PCI or ACPI Mode

Tovarni hodnota: ` "PCI Mode" `\.

Hodnoty:

 - ` "ACPI Mode" ` = 0
 - ` "PCI Mode" ` = 1



*Type:*
null or one of “ACPI Mode”, “PCI Mode”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.lpss-mode



**LPSS Mode** (menu LPSS Configuration), ` Setup+0x24A `, 1 B\.

Napoveda BIOSu: Configure all LPSS Controllers in PCI or ACPI Mode

Tovarni hodnota: ` "PCI Mode" `\.

Hodnoty:

 - ` "ACPI Mode" ` = 0
 - ` "PCI Mode" ` = 1



*Type:*
null or one of “ACPI Mode”, “PCI Mode”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.lvds



**LVDS** (menu LCD Control), ` Setup+0x2B5 `, 1 B\.

Vystup LVDS (volitelny panel)\. (manual str\. 42)

Napoveda BIOSu: Enable/Disable LVDS Support\.

Tovarni hodnota: ` "No LVDS" `\.

Hodnoty:

 - ` "No LVDS" ` = 0: vypnuto
 - ` "LVDS" ` = 3: zapnuto



*Type:*
null or one of “No LVDS”, “LVDS”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.lvds-panel-type



**LVDS Panel Type** (menu LCD Control), ` Setup+0x033 `, 1 B\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "800x480 /LVDS/18Bit" ` = 0
 - ` "640x480 /LVDS/18Bit" ` = 1
 - ` "800x600 /LVDS/18Bit" ` = 2
 - ` "1024x600 /LVDS/18Bit" ` = 3
 - ` "1024x768 /LVDS/18Bit" ` = 4
 - ` "1280x800 /LVDS/18Bit" ` = 5
 - ` "1280x1024/LVDS/48Bit" ` = 6
 - ` "1366x768 /LVDS/24Bit" ` = 7
 - ` "1440x900 /LVDS/48Bit" ` = 8
 - ` "1600x1200/LVDS/48Bit" ` = 9
 - ` "1920x1080/LVDS/48Bit" ` = 10
 - ` "1024x576 /LVDS/18Bit" ` = 11
 - ` "1680x1050/LVDS/48Bit" ` = 12
 - ` "Customize 1" ` = 13
 - ` "Customize 2" ` = 14
 - ` "Customize 3" ` = 15
 - ` "Disabled" ` = 16



*Type:*
null or one of “800x480 /LVDS/18Bit”, “640x480 /LVDS/18Bit”, “800x600 /LVDS/18Bit”, “1024x600 /LVDS/18Bit”, “1024x768 /LVDS/18Bit”, “1280x800 /LVDS/18Bit”, “1280x1024/LVDS/48Bit”, “1366x768 /LVDS/24Bit”, “1440x900 /LVDS/48Bit”, “1600x1200/LVDS/48Bit”, “1920x1080/LVDS/48Bit”, “1024x576 /LVDS/18Bit”, “1680x1050/LVDS/48Bit”, “Customize 1”, “Customize 2”, “Customize 3”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.max-tolud



**Max TOLUD** (menu Memory Configuration), ` Setup+0x32E `, 1 B\.

Napoveda BIOSu: Maximum Value of TOLUD\. Dynamic assignment would adjust TOLUD automatically based on largest MMIO length of installed graphic controller

Tovarni hodnota: ` "Dynamic" `\.

Hodnoty:

 - ` "Dynamic" ` = 0
 - ` "1 GB" ` = 3
 - ` "1.25 GB" ` = 4
 - ` "1.5 GB" ` = 5
 - ` "1.75 GB" ` = 6
 - ` "2 GB" ` = 7
 - ` "2.25 GB" ` = 8
 - ` "2.5 GB" ` = 9
 - ` "2.75 GB" ` = 10
 - ` "3 GB" ` = 11
 - ` "3.25 GB" ` = 12



*Type:*
null or one of “Dynamic”, “1 GB”, “1\.25 GB”, “1\.5 GB”, “1\.75 GB”, “2 GB”, “2\.25 GB”, “2\.5 GB”, “2\.75 GB”, “3 GB”, “3\.25 GB”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.maximum-payload



**Maximum Payload** (menu PCI Express Settings), ` Setup+0x008 `, 1 B\.

Nejvetsi velikost datove casti paketu PCIe\. Auto = dle schopnosti zarizeni\. (manual str\. 26)

Napoveda BIOSu: Set Maximum Payload of PCI Express Device or allow System BIOS to select the value\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "128 Bytes" ` = 0
 - ` "256 Bytes" ` = 1
 - ` "512 Bytes" ` = 2
 - ` "1024 Bytes" ` = 3
 - ` "2048 Bytes" ` = 4
 - ` "4096 Bytes" ` = 5
 - ` "Auto" ` = 55



*Type:*
null or one of “128 Bytes”, “256 Bytes”, “512 Bytes”, “1024 Bytes”, “2048 Bytes”, “4096 Bytes”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.maximum-read-request



**Maximum Read Request** (menu PCI Express Settings), ` Setup+0x009 `, 1 B\.

Nejvetsi velikost jednoho cteciho pozadavku PCIe\. Auto = dle zarizeni\. (manual str\. 26)

Napoveda BIOSu: Set Maximum Read Request Size of PCI Express Device or allow System BIOS to select the value\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "128 Bytes" ` = 0
 - ` "256 Bytes" ` = 1
 - ` "512 Bytes" ` = 2
 - ` "1024 Bytes" ` = 3
 - ` "2048 Bytes" ` = 4
 - ` "4096 Bytes" ` = 5
 - ` "Auto" ` = 55



*Type:*
null or one of “128 Bytes”, “256 Bytes”, “512 Bytes”, “1024 Bytes”, “2048 Bytes”, “4096 Bytes”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.mc-lock



**Mc Lock** (menu Memory Configuration), ` Setup+0x342 `, 1 B\.

Napoveda BIOSu: Enable or disable capacity to lock or not MC registers\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.mdes-bios-status-code



**MDES BIOS Status Code** (menu PCH-FW Configuration), ` Setup+0x3C9 `, 1 B\.

Napoveda BIOSu: Enable/Disable MDES BIOS Status Code\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.me-fw-image-re-flash



**Me FW Image Re-Flash** (menu Firmware Update Configuration), ` Setup+0x3C5 `, 1 B\.

Povoli prepsani firmwaru Intel ME (nutne pro jeho aktualizaci)\. (manual str\. 34)

Napoveda BIOSu: Enable/Disable Me FW Image Re-Flash function\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.me-smbus-thermal-reporting



**ME SMBus Thermal Reporting** (menu bez titulku), ` Setup+0x233 `, 1 B\.

Napoveda BIOSu: Enable or disable ME SMBus Thermal Reporting Configuration

Tovarni hodnota: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.mebx-type



**MEBx Type** (menu PCH-FW Configuration), ` Setup+0x3C8 `, 1 B\.

Napoveda BIOSu: MEBx Type

Tovarni hodnota: ` "None" `\.

Hodnoty:

 - ` "None" ` = 0
 - ` "miniMEBx" ` = 1



*Type:*
null or one of “None”, “miniMEBx”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.memory-device



**Memory Device** (menu DPTF Configuration), ` Setup+0x439 `, 1 B\.

Napoveda BIOSu: Enable/Disable Memory Thermal Device\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.memory-frequency-limiter-custom-profile-control



**Memory Frequency Limiter** (menu Custom Profile Control), ` Setup+0x330 `, 2 B\.

Napoveda BIOSu: Maximum Memory Frequency Selections in Mhz\.

Tovarni hodnota: ` "1333" `\.

Hodnoty:

 - ` "1067" ` = 1067
 - ` "1333" ` = 1333
 - ` "1600" ` = 1600
 - ` "1867" ` = 1867
 - ` "2133" ` = 2133
 - ` "2400" ` = 2400
 - ` "2667" ` = 2677



*Type:*
null or one of “1067”, “1333”, “1600”, “1867”, “2133”, “2400”, “2667”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.memory-frequency-limiter-memory-configuration



**Memory Frequency Limiter** (menu Memory Configuration), ` Setup+0x32F `, 1 B\.

Napoveda BIOSu: Maximum Memory Frequency Selections in Mhz\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0
 - ` "1067" ` = 3
 - ` "1333" ` = 5
 - ` "1600" ` = 7
 - ` "1867" ` = 9
 - ` "2133" ` = 11
 - ` "2400" ` = 13
 - ` "2667" ` = 15



*Type:*
null or one of “Auto”, “1067”, “1333”, “1600”, “1867”, “2133”, “2400”, “2667”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.memory-remap



**Memory Remap** (menu Memory Configuration), ` Setup+0x32B `, 1 B\.

Napoveda BIOSu: Enable or disable memory remap above 4G\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.memory-scrambler



**Memory Scrambler** (menu Memory Configuration), ` Setup+0x339 `, 1 B\.

Napoveda BIOSu: Enable or disable Memory Scrambler support\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.memory-thermal-management

**Memory Thermal Management** (menu Memory Thermal Configuration), ` Setup+0x346 `, 1 B\.

Napoveda BIOSu: Enable or disable Memory Thermal Management\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.minicard-sata-port3



**MiniCard SATA Port3** (menu Platform Misc Configuration), ` Setup+0x41D `, 1 B\.

Napoveda BIOSu: MiniCard SATA Port3\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "1.5DK MiniCard" ` = 1
 - ` "3.3DK MiniCard" ` = 2



*Type:*
null or one of “Disabled”, “1\.5DK MiniCard”, “3\.3DK MiniCard”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.mrc-fast-boot



**MRC Fast Boot** (menu Memory Configuration), ` Setup+0x329 `, 1 B\.

Napoveda BIOSu: Enable or disable MRC fast boot\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.n-a-usbsupport-0x00a



**N/A** (menu USB Configuration), ` UsbSupport+0x00A `, 1 B\.

Napoveda BIOSu: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0
 - ` "Floppy" ` = 1
 - ` "Forced FDD" ` = 2
 - ` "Hard Disk" ` = 3
 - ` "CD-ROM" ` = 4



*Type:*
null or one of “Auto”, “Floppy”, “Forced FDD”, “Hard Disk”, “CD-ROM”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.n-a-usbsupport-0x00b



**N/A** (menu USB Configuration), ` UsbSupport+0x00B `, 1 B\.

Napoveda BIOSu: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0
 - ` "Floppy" ` = 1
 - ` "Forced FDD" ` = 2
 - ` "Hard Disk" ` = 3
 - ` "CD-ROM" ` = 4



*Type:*
null or one of “Auto”, “Floppy”, “Forced FDD”, “Hard Disk”, “CD-ROM”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.n-a-usbsupport-0x00c



**N/A** (menu USB Configuration), ` UsbSupport+0x00C `, 1 B\.

Napoveda BIOSu: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0
 - ` "Floppy" ` = 1
 - ` "Forced FDD" ` = 2
 - ` "Hard Disk" ` = 3
 - ` "CD-ROM" ` = 4



*Type:*
null or one of “Auto”, “Floppy”, “Forced FDD”, “Hard Disk”, “CD-ROM”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.n-a-usbsupport-0x00d



**N/A** (menu USB Configuration), ` UsbSupport+0x00D `, 1 B\.

Napoveda BIOSu: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0
 - ` "Floppy" ` = 1
 - ` "Forced FDD" ` = 2
 - ` "Hard Disk" ` = 3
 - ` "CD-ROM" ` = 4



*Type:*
null or one of “Auto”, “Floppy”, “Forced FDD”, “Hard Disk”, “CD-ROM”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.n-a-usbsupport-0x00e



**N/A** (menu USB Configuration), ` UsbSupport+0x00E `, 1 B\.

Napoveda BIOSu: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0
 - ` "Floppy" ` = 1
 - ` "Forced FDD" ` = 2
 - ` "Hard Disk" ` = 3
 - ` "CD-ROM" ` = 4



*Type:*
null or one of “Auto”, “Floppy”, “Forced FDD”, “Hard Disk”, “CD-ROM”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.n-a-usbsupport-0x00f



**N/A** (menu USB Configuration), ` UsbSupport+0x00F `, 1 B\.

Napoveda BIOSu: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0
 - ` "Floppy" ` = 1
 - ` "Forced FDD" ` = 2
 - ` "Hard Disk" ` = 3
 - ` "CD-ROM" ` = 4



*Type:*
null or one of “Auto”, “Floppy”, “Forced FDD”, “Hard Disk”, “CD-ROM”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.n-a-usbsupport-0x010



**N/A** (menu USB Configuration), ` UsbSupport+0x010 `, 1 B\.

Napoveda BIOSu: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0
 - ` "Floppy" ` = 1
 - ` "Forced FDD" ` = 2
 - ` "Hard Disk" ` = 3
 - ` "CD-ROM" ` = 4



*Type:*
null or one of “Auto”, “Floppy”, “Forced FDD”, “Hard Disk”, “CD-ROM”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.n-a-usbsupport-0x011



**N/A** (menu USB Configuration), ` UsbSupport+0x011 `, 1 B\.

Napoveda BIOSu: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0
 - ` "Floppy" ` = 1
 - ` "Forced FDD" ` = 2
 - ` "Hard Disk" ` = 3
 - ` "CD-ROM" ` = 4



*Type:*
null or one of “Auto”, “Floppy”, “Forced FDD”, “Hard Disk”, “CD-ROM”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.n-a-usbsupport-0x012



**N/A** (menu USB Configuration), ` UsbSupport+0x012 `, 1 B\.

Napoveda BIOSu: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0
 - ` "Floppy" ` = 1
 - ` "Forced FDD" ` = 2
 - ` "Hard Disk" ` = 3
 - ` "CD-ROM" ` = 4



*Type:*
null or one of “Auto”, “Floppy”, “Forced FDD”, “Hard Disk”, “CD-ROM”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.n-a-usbsupport-0x013



**N/A** (menu USB Configuration), ` UsbSupport+0x013 `, 1 B\.

Napoveda BIOSu: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0
 - ` "Floppy" ` = 1
 - ` "Forced FDD" ` = 2
 - ` "Hard Disk" ` = 3
 - ` "CD-ROM" ` = 4



*Type:*
null or one of “Auto”, “Floppy”, “Forced FDD”, “Hard Disk”, “CD-ROM”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.n-a-usbsupport-0x014



**N/A** (menu USB Configuration), ` UsbSupport+0x014 `, 1 B\.

Napoveda BIOSu: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0
 - ` "Floppy" ` = 1
 - ` "Forced FDD" ` = 2
 - ` "Hard Disk" ` = 3
 - ` "CD-ROM" ` = 4



*Type:*
null or one of “Auto”, “Floppy”, “Forced FDD”, “Hard Disk”, “CD-ROM”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.n-a-usbsupport-0x015



**N/A** (menu USB Configuration), ` UsbSupport+0x015 `, 1 B\.

Napoveda BIOSu: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0
 - ` "Floppy" ` = 1
 - ` "Forced FDD" ` = 2
 - ` "Hard Disk" ` = 3
 - ` "CD-ROM" ` = 4



*Type:*
null or one of “Auto”, “Floppy”, “Forced FDD”, “Hard Disk”, “CD-ROM”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.n-a-usbsupport-0x016



**N/A** (menu USB Configuration), ` UsbSupport+0x016 `, 1 B\.

Napoveda BIOSu: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0
 - ` "Floppy" ` = 1
 - ` "Forced FDD" ` = 2
 - ` "Hard Disk" ` = 3
 - ` "CD-ROM" ` = 4



*Type:*
null or one of “Auto”, “Floppy”, “Forced FDD”, “Hard Disk”, “CD-ROM”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.n-a-usbsupport-0x017



**N/A** (menu USB Configuration), ` UsbSupport+0x017 `, 1 B\.

Napoveda BIOSu: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0
 - ` "Floppy" ` = 1
 - ` "Forced FDD" ` = 2
 - ` "Hard Disk" ` = 3
 - ` "CD-ROM" ` = 4



*Type:*
null or one of “Auto”, “Floppy”, “Forced FDD”, “Hard Disk”, “CD-ROM”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.n-a-usbsupport-0x018



**N/A** (menu USB Configuration), ` UsbSupport+0x018 `, 1 B\.

Napoveda BIOSu: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0
 - ` "Floppy" ` = 1
 - ` "Forced FDD" ` = 2
 - ` "Hard Disk" ` = 3
 - ` "CD-ROM" ` = 4



*Type:*
null or one of “Auto”, “Floppy”, “Forced FDD”, “Hard Disk”, “CD-ROM”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.n-a-usbsupport-0x019



**N/A** (menu USB Configuration), ` UsbSupport+0x019 `, 1 B\.

Napoveda BIOSu: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0
 - ` "Floppy" ` = 1
 - ` "Forced FDD" ` = 2
 - ` "Hard Disk" ` = 3
 - ` "CD-ROM" ` = 4



*Type:*
null or one of “Auto”, “Floppy”, “Forced FDD”, “Hard Disk”, “CD-ROM”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.native-aspm



**Native ASPM** (menu Platform Misc Configuration), ` Setup+0x420 `, 1 B\.

Napoveda BIOSu: On enable, Vista will control the ASPM support for the device\. If disabled, the BIOS will\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.native-pcie-enable



**Native PCIE Enable** (menu Platform Misc Configuration), ` Setup+0x41F `, 1 B\.

Napoveda BIOSu: PCI Express Native Support Enable/Disable\. This feature is only available in Vista\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.network-stack-driver-support



**NetWork Stack Driver Support** (menu Boot), ` Setup+0x01E `, 1 B\.

Napoveda BIOSu: If Disabled, NetWork Stack Driver will be skipped\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-frequency-10khz-iccadvancedsetupdatavar-0x000



**New frequency \[10kHz]** (menu bez titulku), ` IccAdvancedSetupDataVar+0x000 `, 2 B\.

Napoveda BIOSu: Requested frequency in 10kHz increments\. Frequency is automatically rounded down to nearest valid value\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Tovarni hodnota: neuvedena\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-frequency-10khz-iccadvancedsetupdatavar-0x002



**New frequency \[10kHz]** (menu bez titulku), ` IccAdvancedSetupDataVar+0x002 `, 2 B\.

Napoveda BIOSu: Requested frequency in 10kHz increments\. Frequency is automatically rounded down to nearest valid value\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Tovarni hodnota: neuvedena\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-frequency-10khz-iccadvancedsetupdatavar-0x004



**New frequency \[10kHz]** (menu bez titulku), ` IccAdvancedSetupDataVar+0x004 `, 2 B\.

Napoveda BIOSu: Requested frequency in 10kHz increments\. Frequency is automatically rounded down to nearest valid value\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Tovarni hodnota: neuvedena\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-frequency-10khz-iccadvancedsetupdatavar-0x006



**New frequency \[10kHz]** (menu bez titulku), ` IccAdvancedSetupDataVar+0x006 `, 2 B\.

Napoveda BIOSu: Requested frequency in 10kHz increments\. Frequency is automatically rounded down to nearest valid value\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Tovarni hodnota: neuvedena\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-frequency-10khz-iccadvancedsetupdatavar-0x008



**New frequency \[10kHz]** (menu bez titulku), ` IccAdvancedSetupDataVar+0x008 `, 2 B\.

Napoveda BIOSu: Requested frequency in 10kHz increments\. Frequency is automatically rounded down to nearest valid value\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Tovarni hodnota: neuvedena\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-frequency-10khz-iccadvancedsetupdatavar-0x00a



**New frequency \[10kHz]** (menu bez titulku), ` IccAdvancedSetupDataVar+0x00A `, 2 B\.

Napoveda BIOSu: Requested frequency in 10kHz increments\. Frequency is automatically rounded down to nearest valid value\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Tovarni hodnota: neuvedena\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-frequency-10khz-iccadvancedsetupdatavar-0x00c



**New frequency \[10kHz]** (menu bez titulku), ` IccAdvancedSetupDataVar+0x00C `, 2 B\.

Napoveda BIOSu: Requested frequency in 10kHz increments\. Frequency is automatically rounded down to nearest valid value\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Tovarni hodnota: neuvedena\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-frequency-10khz-iccadvancedsetupdatavar-0x00e



**New frequency \[10kHz]** (menu bez titulku), ` IccAdvancedSetupDataVar+0x00E `, 2 B\.

Napoveda BIOSu: Requested frequency in 10kHz increments\. Frequency is automatically rounded down to nearest valid value\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Tovarni hodnota: neuvedena\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-ssc-mode-iccadvancedsetupdatavar-0x010



**New SSC Mode:** (menu bez titulku), ` IccAdvancedSetupDataVar+0x010 `, 1 B\.

Napoveda BIOSu: Requested SSC mode\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Tovarni hodnota: ` "down" `\.

Hodnoty:

 - ` "down" ` = 0
 - ` "center" ` = 1
 - ` "up" ` = 2



*Type:*
null or one of “down”, “center”, “up”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-ssc-mode-iccadvancedsetupdatavar-0x011



**New SSC Mode:** (menu bez titulku), ` IccAdvancedSetupDataVar+0x011 `, 1 B\.

Napoveda BIOSu: Requested SSC mode\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Tovarni hodnota: ` "down" `\.

Hodnoty:

 - ` "down" ` = 0
 - ` "center" ` = 1
 - ` "up" ` = 2



*Type:*
null or one of “down”, “center”, “up”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-ssc-mode-iccadvancedsetupdatavar-0x012



**New SSC Mode:** (menu bez titulku), ` IccAdvancedSetupDataVar+0x012 `, 1 B\.

Napoveda BIOSu: Requested SSC mode\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Tovarni hodnota: ` "down" `\.

Hodnoty:

 - ` "down" ` = 0
 - ` "center" ` = 1
 - ` "up" ` = 2



*Type:*
null or one of “down”, “center”, “up”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-ssc-mode-iccadvancedsetupdatavar-0x013



**New SSC Mode:** (menu bez titulku), ` IccAdvancedSetupDataVar+0x013 `, 1 B\.

Napoveda BIOSu: Requested SSC mode\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Tovarni hodnota: ` "down" `\.

Hodnoty:

 - ` "down" ` = 0
 - ` "center" ` = 1
 - ` "up" ` = 2



*Type:*
null or one of “down”, “center”, “up”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-ssc-mode-iccadvancedsetupdatavar-0x014



**New SSC Mode:** (menu bez titulku), ` IccAdvancedSetupDataVar+0x014 `, 1 B\.

Napoveda BIOSu: Requested SSC mode\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Tovarni hodnota: ` "down" `\.

Hodnoty:

 - ` "down" ` = 0
 - ` "center" ` = 1
 - ` "up" ` = 2



*Type:*
null or one of “down”, “center”, “up”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-ssc-mode-iccadvancedsetupdatavar-0x015



**New SSC Mode:** (menu bez titulku), ` IccAdvancedSetupDataVar+0x015 `, 1 B\.

Napoveda BIOSu: Requested SSC mode\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Tovarni hodnota: ` "down" `\.

Hodnoty:

 - ` "down" ` = 0
 - ` "center" ` = 1
 - ` "up" ` = 2



*Type:*
null or one of “down”, “center”, “up”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-ssc-mode-iccadvancedsetupdatavar-0x016



**New SSC Mode:** (menu bez titulku), ` IccAdvancedSetupDataVar+0x016 `, 1 B\.

Napoveda BIOSu: Requested SSC mode\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Tovarni hodnota: ` "down" `\.

Hodnoty:

 - ` "down" ` = 0
 - ` "center" ` = 1
 - ` "up" ` = 2



*Type:*
null or one of “down”, “center”, “up”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-ssc-mode-iccadvancedsetupdatavar-0x017



**New SSC Mode:** (menu bez titulku), ` IccAdvancedSetupDataVar+0x017 `, 1 B\.

Napoveda BIOSu: Requested SSC mode\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Tovarni hodnota: ` "down" `\.

Hodnoty:

 - ` "down" ` = 0
 - ` "center" ` = 1
 - ` "up" ` = 2



*Type:*
null or one of “down”, “center”, “up”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-ssc-spread-percent-0-01-iccadvancedsetupdatavar-0x018



**New SSC spread percent \[0\.01%]** (menu bez titulku), ` IccAdvancedSetupDataVar+0x018 `, 2 B\.

Napoveda BIOSu: Requested SSC percent in 0\.01% increments\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Tovarni hodnota: neuvedena\.



*Type:*
null or integer between 0 and 999 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-ssc-spread-percent-0-01-iccadvancedsetupdatavar-0x01a



**New SSC spread percent \[0\.01%]** (menu bez titulku), ` IccAdvancedSetupDataVar+0x01A `, 2 B\.

Napoveda BIOSu: Requested SSC percent in 0\.01% increments\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Tovarni hodnota: neuvedena\.



*Type:*
null or integer between 0 and 999 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-ssc-spread-percent-0-01-iccadvancedsetupdatavar-0x01c



**New SSC spread percent \[0\.01%]** (menu bez titulku), ` IccAdvancedSetupDataVar+0x01C `, 2 B\.

Napoveda BIOSu: Requested SSC percent in 0\.01% increments\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Tovarni hodnota: neuvedena\.



*Type:*
null or integer between 0 and 999 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-ssc-spread-percent-0-01-iccadvancedsetupdatavar-0x01e



**New SSC spread percent \[0\.01%]** (menu bez titulku), ` IccAdvancedSetupDataVar+0x01E `, 2 B\.

Napoveda BIOSu: Requested SSC percent in 0\.01% increments\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Tovarni hodnota: neuvedena\.



*Type:*
null or integer between 0 and 999 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-ssc-spread-percent-0-01-iccadvancedsetupdatavar-0x020



**New SSC spread percent \[0\.01%]** (menu bez titulku), ` IccAdvancedSetupDataVar+0x020 `, 2 B\.

Napoveda BIOSu: Requested SSC percent in 0\.01% increments\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Tovarni hodnota: neuvedena\.



*Type:*
null or integer between 0 and 999 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-ssc-spread-percent-0-01-iccadvancedsetupdatavar-0x022



**New SSC spread percent \[0\.01%]** (menu bez titulku), ` IccAdvancedSetupDataVar+0x022 `, 2 B\.

Napoveda BIOSu: Requested SSC percent in 0\.01% increments\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Tovarni hodnota: neuvedena\.



*Type:*
null or integer between 0 and 999 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-ssc-spread-percent-0-01-iccadvancedsetupdatavar-0x024



**New SSC spread percent \[0\.01%]** (menu bez titulku), ` IccAdvancedSetupDataVar+0x024 `, 2 B\.

Napoveda BIOSu: Requested SSC percent in 0\.01% increments\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Tovarni hodnota: neuvedena\.



*Type:*
null or integer between 0 and 999 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-ssc-spread-percent-0-01-iccadvancedsetupdatavar-0x026



**New SSC spread percent \[0\.01%]** (menu bez titulku), ` IccAdvancedSetupDataVar+0x026 `, 2 B\.

Napoveda BIOSu: Requested SSC percent in 0\.01% increments\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Tovarni hodnota: neuvedena\.



*Type:*
null or integer between 0 and 999 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.nfc-device



**NFC Device** (menu PCH-IO Configuration), ` Setup+0x29F `, 1 B\.

Napoveda BIOSu: Select NFC

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "SKTD000" ` = 1
 - ` "NXP5442" ` = 2
 - ` "ICV0A12" ` = 3



*Type:*
null or one of “Disabled”, “SKTD000”, “NXP5442”, “ICV0A12”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.nfer-pci-express-root-port-1



**NFER** (menu PCI Express Root Port 1), ` Setup+0x0BC `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Device Non-Fatal Error Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.nfer-pci-express-root-port-2



**NFER** (menu PCI Express Root Port 2), ` Setup+0x0BD `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Device Non-Fatal Error Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.nfer-pci-express-root-port-3



**NFER** (menu PCI Express Root Port 3), ` Setup+0x0BE `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Device Non-Fatal Error Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.nfer-pci-express-root-port-4



**NFER** (menu PCI Express Root Port 4), ` Setup+0x0BF `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Device Non-Fatal Error Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.nfer-pci-express-root-port-5



**NFER** (menu PCI Express Root Port 5), ` Setup+0x0C0 `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Device Non-Fatal Error Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.nfer-pci-express-root-port-6



**NFER** (menu PCI Express Root Port 6), ` Setup+0x0C1 `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Device Non-Fatal Error Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.nfer-pci-express-root-port-7



**NFER** (menu PCI Express Root Port 7), ` Setup+0x0C2 `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Device Non-Fatal Error Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.nfer-pci-express-root-port-8



**NFER** (menu PCI Express Root Port 8), ` Setup+0x0C3 `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Device Non-Fatal Error Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.nmode-support



**NMode Support** (menu Memory Configuration), ` Setup+0x338 `, 1 B\.

Napoveda BIOSu: NMode Support Option\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0
 - ` "1N Mode" ` = 1
 - ` "2N Mode" ` = 2



*Type:*
null or one of “Auto”, “1N Mode”, “2N Mode”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.no-snoop



**No Snoop** (menu PCI Express Settings), ` Setup+0x007 `, 1 B\.

Povoli transakce bez kontroly koherence cache CPU\. (manual str\. 26)

Napoveda BIOSu: Enables or Disables PCI Express Device No Snoop option\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-multiplier-pci-express-root-port-1



**Non Snoop Latency Multiplier** (menu PCI Express Root Port 1), ` Setup+0x14C `, 1 B\.

Napoveda BIOSu: Non Snoop Latency Multiplier for PCH PCIE\.

Tovarni hodnota: ` "1024 ns" `\.

Hodnoty:

 - ` "1 ns" ` = 0
 - ` "32 ns" ` = 1
 - ` "1024 ns" ` = 2
 - ` "32768 ns" ` = 3
 - ` "1048576 ns" ` = 4
 - ` "33554432 ns" ` = 5



*Type:*
null or one of “1 ns”, “32 ns”, “1024 ns”, “32768 ns”, “1048576 ns”, “33554432 ns”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-multiplier-pci-express-root-port-2



**Non Snoop Latency Multiplier** (menu PCI Express Root Port 2), ` Setup+0x14D `, 1 B\.

Napoveda BIOSu: Non Snoop Latency Multiplier for PCH PCIE\.

Tovarni hodnota: ` "1024 ns" `\.

Hodnoty:

 - ` "1 ns" ` = 0
 - ` "32 ns" ` = 1
 - ` "1024 ns" ` = 2
 - ` "32768 ns" ` = 3
 - ` "1048576 ns" ` = 4
 - ` "33554432 ns" ` = 5



*Type:*
null or one of “1 ns”, “32 ns”, “1024 ns”, “32768 ns”, “1048576 ns”, “33554432 ns”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-multiplier-pci-express-root-port-3



**Non Snoop Latency Multiplier** (menu PCI Express Root Port 3), ` Setup+0x14E `, 1 B\.

Napoveda BIOSu: Non Snoop Latency Multiplier for PCH PCIE\.

Tovarni hodnota: ` "1024 ns" `\.

Hodnoty:

 - ` "1 ns" ` = 0
 - ` "32 ns" ` = 1
 - ` "1024 ns" ` = 2
 - ` "32768 ns" ` = 3
 - ` "1048576 ns" ` = 4
 - ` "33554432 ns" ` = 5



*Type:*
null or one of “1 ns”, “32 ns”, “1024 ns”, “32768 ns”, “1048576 ns”, “33554432 ns”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-multiplier-pci-express-root-port-4



**Non Snoop Latency Multiplier** (menu PCI Express Root Port 4), ` Setup+0x14F `, 1 B\.

Napoveda BIOSu: Non Snoop Latency Multiplier for PCH PCIE\.

Tovarni hodnota: ` "1024 ns" `\.

Hodnoty:

 - ` "1 ns" ` = 0
 - ` "32 ns" ` = 1
 - ` "1024 ns" ` = 2
 - ` "32768 ns" ` = 3
 - ` "1048576 ns" ` = 4
 - ` "33554432 ns" ` = 5



*Type:*
null or one of “1 ns”, “32 ns”, “1024 ns”, “32768 ns”, “1048576 ns”, “33554432 ns”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-multiplier-pci-express-root-port-5



**Non Snoop Latency Multiplier** (menu PCI Express Root Port 5), ` Setup+0x150 `, 1 B\.

Napoveda BIOSu: Non Snoop Latency Multiplier for PCH PCIE\.

Tovarni hodnota: ` "1024 ns" `\.

Hodnoty:

 - ` "1 ns" ` = 0
 - ` "32 ns" ` = 1
 - ` "1024 ns" ` = 2
 - ` "32768 ns" ` = 3
 - ` "1048576 ns" ` = 4
 - ` "33554432 ns" ` = 5



*Type:*
null or one of “1 ns”, “32 ns”, “1024 ns”, “32768 ns”, “1048576 ns”, “33554432 ns”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-multiplier-pci-express-root-port-6



**Non Snoop Latency Multiplier** (menu PCI Express Root Port 6), ` Setup+0x151 `, 1 B\.

Napoveda BIOSu: Non Snoop Latency Multiplier for PCH PCIE\.

Tovarni hodnota: ` "1024 ns" `\.

Hodnoty:

 - ` "1 ns" ` = 0
 - ` "32 ns" ` = 1
 - ` "1024 ns" ` = 2
 - ` "32768 ns" ` = 3
 - ` "1048576 ns" ` = 4
 - ` "33554432 ns" ` = 5



*Type:*
null or one of “1 ns”, “32 ns”, “1024 ns”, “32768 ns”, “1048576 ns”, “33554432 ns”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-multiplier-pci-express-root-port-7



**Non Snoop Latency Multiplier** (menu PCI Express Root Port 7), ` Setup+0x152 `, 1 B\.

Napoveda BIOSu: Non Snoop Latency Multiplier for PCH PCIE\.

Tovarni hodnota: ` "1024 ns" `\.

Hodnoty:

 - ` "1 ns" ` = 0
 - ` "32 ns" ` = 1
 - ` "1024 ns" ` = 2
 - ` "32768 ns" ` = 3
 - ` "1048576 ns" ` = 4
 - ` "33554432 ns" ` = 5



*Type:*
null or one of “1 ns”, “32 ns”, “1024 ns”, “32768 ns”, “1048576 ns”, “33554432 ns”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-multiplier-pci-express-root-port-8



**Non Snoop Latency Multiplier** (menu PCI Express Root Port 8), ` Setup+0x153 `, 1 B\.

Napoveda BIOSu: Non Snoop Latency Multiplier for PCH PCIE\.

Tovarni hodnota: ` "1024 ns" `\.

Hodnoty:

 - ` "1 ns" ` = 0
 - ` "32 ns" ` = 1
 - ` "1024 ns" ` = 2
 - ` "32768 ns" ` = 3
 - ` "1048576 ns" ` = 4
 - ` "33554432 ns" ` = 5



*Type:*
null or one of “1 ns”, “32 ns”, “1024 ns”, “32768 ns”, “1048576 ns”, “33554432 ns”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-ocerride-pci-express-root-port-1



**Non Snoop Latency Ocerride** (menu PCI Express Root Port 1), ` Setup+0x144 `, 1 B\.

Napoveda BIOSu: Non Snoop Latency Ocerride for PCH PCIE\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Manual" ` = 1
 - ` "Auto" ` = 2



*Type:*
null or one of “Disabled”, “Manual”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-ocerride-pci-express-root-port-2



**Non Snoop Latency Ocerride** (menu PCI Express Root Port 2), ` Setup+0x145 `, 1 B\.

Napoveda BIOSu: Non Snoop Latency Ocerride for PCH PCIE\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Manual" ` = 1
 - ` "Auto" ` = 2



*Type:*
null or one of “Disabled”, “Manual”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-ocerride-pci-express-root-port-3



**Non Snoop Latency Ocerride** (menu PCI Express Root Port 3), ` Setup+0x146 `, 1 B\.

Napoveda BIOSu: Non Snoop Latency Ocerride for PCH PCIE\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Manual" ` = 1
 - ` "Auto" ` = 2



*Type:*
null or one of “Disabled”, “Manual”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-ocerride-pci-express-root-port-4



**Non Snoop Latency Ocerride** (menu PCI Express Root Port 4), ` Setup+0x147 `, 1 B\.

Napoveda BIOSu: Non Snoop Latency Ocerride for PCH PCIE\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Manual" ` = 1
 - ` "Auto" ` = 2



*Type:*
null or one of “Disabled”, “Manual”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-ocerride-pci-express-root-port-5



**Non Snoop Latency Ocerride** (menu PCI Express Root Port 5), ` Setup+0x148 `, 1 B\.

Napoveda BIOSu: Non Snoop Latency Ocerride for PCH PCIE\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Manual" ` = 1
 - ` "Auto" ` = 2



*Type:*
null or one of “Disabled”, “Manual”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-ocerride-pci-express-root-port-6



**Non Snoop Latency Ocerride** (menu PCI Express Root Port 6), ` Setup+0x149 `, 1 B\.

Napoveda BIOSu: Non Snoop Latency Ocerride for PCH PCIE\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Manual" ` = 1
 - ` "Auto" ` = 2



*Type:*
null or one of “Disabled”, “Manual”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-ocerride-pci-express-root-port-7



**Non Snoop Latency Ocerride** (menu PCI Express Root Port 7), ` Setup+0x14A `, 1 B\.

Napoveda BIOSu: Non Snoop Latency Ocerride for PCH PCIE\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Manual" ` = 1
 - ` "Auto" ` = 2



*Type:*
null or one of “Disabled”, “Manual”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-ocerride-pci-express-root-port-8



**Non Snoop Latency Ocerride** (menu PCI Express Root Port 8), ` Setup+0x14B `, 1 B\.

Napoveda BIOSu: Non Snoop Latency Ocerride for PCH PCIE\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Manual" ` = 1
 - ` "Auto" ` = 2



*Type:*
null or one of “Disabled”, “Manual”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-value-pci-express-root-port-1



**Non Snoop Latency Value** (menu PCI Express Root Port 1), ` Setup+0x154 `, 1 B\.

Napoveda BIOSu: Non Snoop Latency Value for PCH PCIE\.

Tovarni hodnota: ` 60 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-value-pci-express-root-port-2



**Non Snoop Latency Value** (menu PCI Express Root Port 2), ` Setup+0x155 `, 1 B\.

Napoveda BIOSu: Non Snoop Latency Value for PCH PCIE\.

Tovarni hodnota: ` 60 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-value-pci-express-root-port-3



**Non Snoop Latency Value** (menu PCI Express Root Port 3), ` Setup+0x156 `, 1 B\.

Napoveda BIOSu: Non Snoop Latency Value for PCH PCIE\.

Tovarni hodnota: ` 60 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-value-pci-express-root-port-4



**Non Snoop Latency Value** (menu PCI Express Root Port 4), ` Setup+0x157 `, 1 B\.

Napoveda BIOSu: Non Snoop Latency Value for PCH PCIE\.

Tovarni hodnota: ` 60 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-value-pci-express-root-port-5



**Non Snoop Latency Value** (menu PCI Express Root Port 5), ` Setup+0x158 `, 1 B\.

Napoveda BIOSu: Non Snoop Latency Value for PCH PCIE\.

Tovarni hodnota: ` 60 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-value-pci-express-root-port-6



**Non Snoop Latency Value** (menu PCI Express Root Port 6), ` Setup+0x159 `, 1 B\.

Napoveda BIOSu: Non Snoop Latency Value for PCH PCIE\.

Tovarni hodnota: ` 60 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-value-pci-express-root-port-7



**Non Snoop Latency Value** (menu PCI Express Root Port 7), ` Setup+0x15A `, 1 B\.

Napoveda BIOSu: Non Snoop Latency Value for PCH PCIE\.

Tovarni hodnota: ` 60 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-value-pci-express-root-port-8



**Non Snoop Latency Value** (menu PCI Express Root Port 8), ` Setup+0x15B `, 1 B\.

Napoveda BIOSu: Non Snoop Latency Value for PCH PCIE\.

Tovarni hodnota: ` 60 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ntrig-digitizer-touch-panel



**NTRIG Digitizer Touch Panel** (menu LPSS Configuration), ` Setup+0x254 `, 1 B\.

Napoveda BIOSu: Enables/Disables the NTRIG Digitizer Touch Panel

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.open-loop-therm-manage



**Open Loop Therm Manage** (menu Memory Thermal Reporting), ` Setup+0x351 `, 1 B\.

Napoveda BIOSu: Enable: OLTM pcode algorithm will be used\. Note: CLTM will preceed OLTM\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.option-rom-messages



**Option ROM Messages** (menu CSM16 Parameters), ` Setup+0x3B0 `, 1 B\.

Napoveda BIOSu: Set display mode for Option ROM

Tovarni hodnota: ` "Force BIOS" `\.

Hodnoty:

 - ` "Keep Current" ` = 0
 - ` "Force BIOS" ` = 1



*Type:*
null or one of “Keep Current”, “Force BIOS”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.orom-ui-and-banner



**OROM UI and BANNER** (menu Software Feature Mask Configuration), ` Setup+0x218 `, 1 B\.

Napoveda BIOSu: If enabled, then the OROM UI is shown\. Otherwise, no OROM banner or information will be displayed if all disks and RAID volumes are Normal\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.orom-ui-delay



**OROM UI Delay** (menu Software Feature Mask Configuration), ` Setup+0x21D `, 1 B\.

Napoveda BIOSu: If enabled, indicates the delay of the OROM UI Splash Screen in a normal status\.

Tovarni hodnota: ` "2 Seconds" `\.

Hodnoty:

 - ` "2 Seconds" ` = 0
 - ` "4 Seconds" ` = 1
 - ` "6 Seconds" ` = 2
 - ` "8 Seconds" ` = 3



*Type:*
null or one of “2 Seconds”, “4 Seconds”, “6 Seconds”, “8 Seconds”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.os-timer



**OS Timer** (menu AMT Configuration), ` Setup+0x3E2 `, 2 B\.

Limit watchdogu AMT pro start OS\. (manual str\. 34)

Napoveda BIOSu: Set OS watchdog timer\.

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.other-pci-device-rom-priority



**Other PCI device ROM priority** (menu CSM parameters), ` Setup+0x46D `, 1 B\.

Napoveda BIOSu: For PCI devices other than Network, Mass storage or Video defines which OpROM to launch

Tovarni hodnota: ` "UEFI OpROM" `\.

Hodnoty:

 - ` "Legacy OpROM" ` = 0
 - ` "UEFI OpROM" ` = 1



*Type:*
null or one of “Legacy OpROM”, “UEFI OpROM”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.out-of-band-mgmt-port



**Out-of-Band Mgmt Port** (menu Console Redirection Settings), ` Setup+0x48B `, 1 B\.

Napoveda BIOSu: Microsoft Windows Emergency Management Services (EMS) allows for remote management of a Windows Server OS through a serial port\.

Tovarni hodnota: ` "COM0" `\.

Hodnoty:

 - ` "COM0" ` = 0
 - ` "" ` = 1



*Type:*
null or one of “COM0”, “”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.output-select



**Output Select** (menu AMI Graphic Output Protocol Policy), ` Setup+0x499 `, 1 B\.

Napoveda BIOSu: Output Interface

Tovarni hodnota: ` "Unknown Device" `\.

Hodnoty:

 - ` "Unknown Device" ` = 0



*Type:*
null or value “Unknown Device” (singular enum)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.overclocking-lock



**Overclocking lock** (menu CPU Configuration), ` Setup+0x037 `, 1 B\.

Napoveda BIOSu: FLEX_RATIO(194) MSR

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.p-state-capping



**P-state Capping** (menu Platform Misc Configuration), ` Setup+0x417 `, 1 B\.

Napoveda BIOSu: Set _PPC and send ACPI notification\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.panel-color-depth



**Panel Color Depth** (menu LCD Control), ` Setup+0x2B6 `, 1 B\.

Napoveda BIOSu: Select the LFP Panel Color Depth

Tovarni hodnota: ` "18 Bit" `\.

Hodnoty:

 - ` "18 Bit" ` = 0
 - ` "24 Bit" ` = 1



*Type:*
null or one of “18 Bit”, “24 Bit”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.panel-power-enable



**Panel Power Enable** (menu Graphics Configuration), ` Setup+0x2B4 `, 1 B\.

Napajeni displejoveho panelu (eDP/LVDS) rizene grafikou\. (manual str\. 41)

Napoveda BIOSu: Enable/Disable forcing of Panel Power in the BIOS\.

Tovarni hodnota: ` "VBIOS Default" `\.

Hodnoty:

 - ` "VBIOS Default" ` = 0
 - ` "Enabled" ` = 1
 - ` "CRT" ` = 4
 - ` "LVDS" ` = 8
 - ` "EFP2" ` = 64



*Type:*
null or one of “VBIOS Default”, “Enabled”, “CRT”, “LVDS”, “EFP2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.panel-scaling



**Panel Scaling** (menu LCD Control), ` Setup+0x2A6 `, 1 B\.

Napoveda BIOSu: Select the LCD panel scaling option used by the Internal Graphics Device\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0
 - ` "Off" ` = 1
 - ` "Force Scaling" ` = 6



*Type:*
null or one of “Auto”, “Off”, “Force Scaling”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.parity-0x473



**Parity** (menu bez titulku), ` Setup+0x473 `, 1 B\.

Napoveda BIOSu: A parity bit can be sent with the data bits to detect some transmission errors\. Even: parity bit is 0 if the num of 1’s in the data bits is even\. Odd: parity bit is 0 if num of 1’s in the data bits is odd\.  Mark: parity bit is always 1\. Space: Parity bit is always 0\. Mark and Space Parity do not allow for error detection\. They can be used as an additional data bit\.

Tovarni hodnota: ` "None" `\.

Hodnoty:

 - ` "None" ` = 1
 - ` "Even" ` = 2
 - ` "Odd" ` = 3
 - ` "Mark" ` = 4
 - ` "Space" ` = 5



*Type:*
null or one of “None”, “Even”, “Odd”, “Mark”, “Space”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.parity-com0

**Parity** (menu COM0), ` Setup+0x472 `, 1 B\.

Napoveda BIOSu: A parity bit can be sent with the data bits to detect some transmission errors\. Even: parity bit is 0 if the num of 1’s in the data bits is even\. Odd: parity bit is 0 if num of 1’s in the data bits is odd\.  Mark: parity bit is always 1\. Space: Parity bit is always 0\. Mark and Space Parity do not allow for error detection\. They can be used as an additional data bit\.

Tovarni hodnota: ` "None" `\.

Hodnoty:

 - ` "None" ` = 1
 - ` "Even" ` = 2
 - ` "Odd" ` = 3
 - ` "Mark" ` = 4
 - ` "Space" ` = 5



*Type:*
null or one of “None”, “Even”, “Odd”, “Mark”, “Space”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.passive-policy



**Passive Policy** (menu Policy Configuration), ` Setup+0x464 `, 1 B\.

Napoveda BIOSu: Enable/Disable Passive Policy\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.passive-tc1-value



**Passive TC1 Value** (menu Platform Thermal Configuration), ` Setup+0x226 `, 1 B\.

Napoveda BIOSu: This value sets the TC1 value for the ACPI Passive Cooling Formula\. Range 1 - 16

Tovarni hodnota: ` 1 `\.



*Type:*
null or integer between 1 and 16 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.passive-tc2-value



**Passive TC2 Value** (menu Platform Thermal Configuration), ` Setup+0x227 `, 1 B\.

Napoveda BIOSu: This value value sets the TC2 value for the ACPI Passive Cooling Formula\. Range 1 - 16

Tovarni hodnota: ` 5 `\.



*Type:*
null or integer between 1 and 16 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.passive-thermal-trip-point-0x431



**Passive Thermal Trip Point** (menu DPTF Configuration), ` Setup+0x431 `, 1 B\.

Napoveda BIOSu: This value controls the temperature of the ACPI Passive Thermal Trip Point\.

Tovarni hodnota: ` "79 C" `\.

Hodnoty:

 - ` "15 C" ` = 15
 - ` "23 C" ` = 23
 - ` "31 C" ` = 31
 - ` "39 C" ` = 39
 - ` "47 C" ` = 47
 - ` "55 C" ` = 55
 - ` "63 C" ` = 63
 - ` "71 C" ` = 71
 - ` "79 C" ` = 79
 - ` "87 C" ` = 87
 - ` "95 C" ` = 95
 - ` "103 C" ` = 103
 - ` "111 C" ` = 111
 - ` "119 C" ` = 119
 - ` "Disabled" ` = 127



*Type:*
null or one of “15 C”, “23 C”, “31 C”, “39 C”, “47 C”, “55 C”, “63 C”, “71 C”, “79 C”, “87 C”, “95 C”, “103 C”, “111 C”, “119 C”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.passive-thermal-trip-point-0x436



**Passive Thermal Trip Point** (menu DPTF Configuration), ` Setup+0x436 `, 1 B\.

Napoveda BIOSu: This value controls the temperature of the ACPI Passive Thermal Trip Point\.

Tovarni hodnota: ` "79 C" `\.

Hodnoty:

 - ` "15 C" ` = 15
 - ` "23 C" ` = 23
 - ` "31 C" ` = 31
 - ` "39 C" ` = 39
 - ` "47 C" ` = 47
 - ` "55 C" ` = 55
 - ` "63 C" ` = 63
 - ` "71 C" ` = 71
 - ` "79 C" ` = 79
 - ` "87 C" ` = 87
 - ` "95 C" ` = 95
 - ` "103 C" ` = 103
 - ` "111 C" ` = 111
 - ` "119 C" ` = 119
 - ` "Disabled" ` = 127



*Type:*
null or one of “15 C”, “23 C”, “31 C”, “39 C”, “47 C”, “55 C”, “63 C”, “71 C”, “79 C”, “87 C”, “95 C”, “103 C”, “111 C”, “119 C”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.passive-thermal-trip-point-0x43b



**Passive Thermal Trip Point** (menu DPTF Configuration), ` Setup+0x43B `, 1 B\.

Napoveda BIOSu: This value controls the temperature of the ACPI Passive Thermal Trip Point\.

Tovarni hodnota: ` "71 C" `\.

Hodnoty:

 - ` "15 C" ` = 15
 - ` "23 C" ` = 23
 - ` "31 C" ` = 31
 - ` "39 C" ` = 39
 - ` "47 C" ` = 47
 - ` "55 C" ` = 55
 - ` "63 C" ` = 63
 - ` "71 C" ` = 71
 - ` "79 C" ` = 79
 - ` "87 C" ` = 87
 - ` "95 C" ` = 95
 - ` "103 C" ` = 103
 - ` "111 C" ` = 111
 - ` "119 C" ` = 119
 - ` "Disabled" ` = 127



*Type:*
null or one of “15 C”, “23 C”, “31 C”, “39 C”, “47 C”, “55 C”, “63 C”, “71 C”, “79 C”, “87 C”, “95 C”, “103 C”, “111 C”, “119 C”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.passive-thermal-trip-point-0x440



**Passive Thermal Trip Point** (menu DPTF Configuration), ` Setup+0x440 `, 1 B\.

Napoveda BIOSu: This value controls the temperature of the ACPI Passive Thermal Trip Point\.

Tovarni hodnota: ` "71 C" `\.

Hodnoty:

 - ` "15 C" ` = 15
 - ` "23 C" ` = 23
 - ` "31 C" ` = 31
 - ` "39 C" ` = 39
 - ` "47 C" ` = 47
 - ` "55 C" ` = 55
 - ` "63 C" ` = 63
 - ` "71 C" ` = 71
 - ` "79 C" ` = 79
 - ` "87 C" ` = 87
 - ` "95 C" ` = 95
 - ` "103 C" ` = 103
 - ` "111 C" ` = 111
 - ` "119 C" ` = 119
 - ` "Disabled" ` = 127



*Type:*
null or one of “15 C”, “23 C”, “31 C”, “39 C”, “47 C”, “55 C”, “63 C”, “71 C”, “79 C”, “87 C”, “95 C”, “103 C”, “111 C”, “119 C”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.passive-thermal-trip-point-0x445



**Passive Thermal Trip Point** (menu DPTF Configuration), ` Setup+0x445 `, 1 B\.

Napoveda BIOSu: This value controls the temperature of the ACPI Passive Thermal Trip Point\.

Tovarni hodnota: ` "71 C" `\.

Hodnoty:

 - ` "15 C" ` = 15
 - ` "23 C" ` = 23
 - ` "31 C" ` = 31
 - ` "39 C" ` = 39
 - ` "47 C" ` = 47
 - ` "55 C" ` = 55
 - ` "63 C" ` = 63
 - ` "71 C" ` = 71
 - ` "79 C" ` = 79
 - ` "87 C" ` = 87
 - ` "95 C" ` = 95
 - ` "103 C" ` = 103
 - ` "111 C" ` = 111
 - ` "119 C" ` = 119
 - ` "Disabled" ` = 127



*Type:*
null or one of “15 C”, “23 C”, “31 C”, “39 C”, “47 C”, “55 C”, “63 C”, “71 C”, “79 C”, “87 C”, “95 C”, “103 C”, “111 C”, “119 C”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.passive-thermal-trip-point-0x44a



**Passive Thermal Trip Point** (menu DPTF Configuration), ` Setup+0x44A `, 1 B\.

Napoveda BIOSu: This value controls the temperature of the ACPI Passive Thermal Trip Point\.

Tovarni hodnota: ` "71 C" `\.

Hodnoty:

 - ` "15 C" ` = 15
 - ` "23 C" ` = 23
 - ` "31 C" ` = 31
 - ` "39 C" ` = 39
 - ` "47 C" ` = 47
 - ` "55 C" ` = 55
 - ` "63 C" ` = 63
 - ` "71 C" ` = 71
 - ` "79 C" ` = 79
 - ` "87 C" ` = 87
 - ` "95 C" ` = 95
 - ` "103 C" ` = 103
 - ` "111 C" ` = 111
 - ` "119 C" ` = 119
 - ` "Disabled" ` = 127



*Type:*
null or one of “15 C”, “23 C”, “31 C”, “39 C”, “47 C”, “55 C”, “63 C”, “71 C”, “79 C”, “87 C”, “95 C”, “103 C”, “111 C”, “119 C”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.passive-thermal-trip-point-0x44f



**Passive Thermal Trip Point** (menu DPTF Configuration), ` Setup+0x44F `, 1 B\.

Napoveda BIOSu: This value controls the temperature of the ACPI Passive Thermal Trip Point\.

Tovarni hodnota: ` "71 C" `\.

Hodnoty:

 - ` "15 C" ` = 15
 - ` "23 C" ` = 23
 - ` "31 C" ` = 31
 - ` "39 C" ` = 39
 - ` "47 C" ` = 47
 - ` "55 C" ` = 55
 - ` "63 C" ` = 63
 - ` "71 C" ` = 71
 - ` "79 C" ` = 79
 - ` "87 C" ` = 87
 - ` "95 C" ` = 95
 - ` "103 C" ` = 103
 - ` "111 C" ` = 111
 - ` "119 C" ` = 119
 - ` "Disabled" ` = 127



*Type:*
null or one of “15 C”, “23 C”, “31 C”, “39 C”, “47 C”, “55 C”, “63 C”, “71 C”, “79 C”, “87 C”, “95 C”, “103 C”, “111 C”, “119 C”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.passive-trip-point



**Passive Trip Point** (menu Platform Thermal Configuration), ` Setup+0x224 `, 1 B\.

Napoveda BIOSu: This value controls the temperature of the ACPI Passive Trip Point - the point in which the OS will begin throttling the processor\.

Tovarni hodnota: ` "95 C" `\.

Hodnoty:

 - ` "15 C" ` = 15
 - ` "23 C" ` = 23
 - ` "31 C" ` = 31
 - ` "39 C" ` = 39
 - ` "47 C" ` = 47
 - ` "55 C" ` = 55
 - ` "63 C" ` = 63
 - ` "71 C" ` = 71
 - ` "79 C" ` = 79
 - ` "87 C" ` = 87
 - ` "95 C" ` = 95
 - ` "103 C" ` = 103
 - ` "111 C" ` = 111
 - ` "119 C" ` = 119
 - ` "Disabled" ` = 127



*Type:*
null or one of “15 C”, “23 C”, “31 C”, “39 C”, “47 C”, “55 C”, “63 C”, “71 C”, “79 C”, “87 C”, “95 C”, “103 C”, “111 C”, “119 C”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.passive-tsp-value



**Passive TSP Value** (menu Platform Thermal Configuration), ` Setup+0x228 `, 1 B\.

Napoveda BIOSu: This item sets the TSP value for the ACPI Passive Cooling Formula\.  It represents in tenths of a second how often the OS will read the temperature when passive cooling is enabled\. Range 2 - 32

Tovarni hodnota: ` 10 `\.



*Type:*
null or integer between 2 and 32 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pch-alert



**PCH Alert** (menu bez titulku), ` Setup+0x22F `, 1 B\.

Napoveda BIOSu: PCH Alert pin enable

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pch-cross-throttling



**PCH Cross Throttling** (menu PCH-IO Configuration), ` Setup+0x22C `, 1 B\.

Napoveda BIOSu: Enable or disable the PCH Cross Throttling feature\.

Tovarni hodnota: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pch-hot-level-select



**PCH Hot Level Select** (menu Platform Thermal Configuration), ` Setup+0x231 `, 1 B\.

Napoveda BIOSu: PCHHOT\#: This signal is used to indicate a PCH temperature out of bounds condition to an external EC, when PCH temperature is greater than value programmed by BIOS\. An external pull-up resistor is required on this signal\.

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 127 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pch-temp-read



**PCH Temp Read** (menu bez titulku), ` Setup+0x22D `, 1 B\.

Napoveda BIOSu: PCH Temperature Read Enable

Tovarni hodnota: true\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pch-thermal-device-dptf-configuration



**PCH Thermal Device** (menu DPTF Configuration), ` Setup+0x434 `, 1 B\.

Napoveda BIOSu: Enable/Disable PCH Thermal Device\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pch-thermal-device-platform-thermal-configuration



**PCH Thermal Device** (menu Platform Thermal Configuration), ` Setup+0x22B `, 1 B\.

Napoveda BIOSu: Enable or disable PCH Thermal Device(D31:F6)

Tovarni hodnota: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pci-express-clock-gating



**PCI Express Clock Gating** (menu PCI Express Configuration), ` Setup+0x098 `, 1 B\.

Vypinani hodin nepouzitych korenovych portu PCIe\. (manual str\. 45)

Napoveda BIOSu: Enable or disable PCI Express Clock Gating for each root port\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pci-express-root-port-1



**PCI Express Root Port 1** (menu PCI Express Root Port 1), ` Setup+0x09C `, 1 B\.

Zapne nebo vypne korenovy port PCIe 1\. (manual str\. 45)

Napoveda BIOSu: Enable or disable LAN2\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pci-express-root-port-2



**PCI Express Root Port 2** (menu PCI Express Root Port 2), ` Setup+0x09D `, 1 B\.

Zapne nebo vypne korenovy port PCIe 2\. (manual str\. 45)

Napoveda BIOSu: Enable or disable LAN2\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pci-express-root-port-3



**PCI Express Root Port 3** (menu PCI Express Root Port 3), ` Setup+0x09E `, 1 B\.

Zapne nebo vypne korenovy port PCIe 3\. (manual str\. 45)

Napoveda BIOSu: Enable or disable LAN2\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pci-express-root-port-5



**PCI Express Root Port 5** (menu PCI Express Root Port 5), ` Setup+0x0A0 `, 1 B\.

Zapne nebo vypne korenovy port PCIe 5\. (manual str\. 45)

Napoveda BIOSu: Enable or disable LAN2\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pci-express-root-port-6



**PCI Express Root Port 6** (menu PCI Express Root Port 6), ` Setup+0x0A1 `, 1 B\.

Zapne nebo vypne korenovy port PCIe 6\. (manual str\. 45)

Napoveda BIOSu: Enable or disable LAN2\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pci-express-root-port-7



**PCI Express Root Port 7** (menu PCI Express Root Port 7), ` Setup+0x0A2 `, 1 B\.

Zapne nebo vypne korenovy port PCIe 7\. (manual str\. 45)

Napoveda BIOSu: Enable or disable LAN2\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pci-express-root-port-8



**PCI Express Root Port 8** (menu PCI Express Root Port 8), ` Setup+0x0A3 `, 1 B\.

Zapne nebo vypne korenovy port PCIe 8\. (manual str\. 45)

Napoveda BIOSu: Enable or disable LAN2\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pci-latency-timer



**PCI Latency Timer** (menu PCI Subsystem Settings), ` Setup+0x001 `, 1 B\.

Kolik taktu sbernice PCI smi zarizeni drzet sbernici, nez ji musi uvolnit\. Vyssi hodnota = vetsi propustnost jednoho zarizeni, horsi odezva ostatnich\. (manual str\. 25)

Napoveda BIOSu: Value to be programmed into PCI Latency Timer Register\.

Tovarni hodnota: ` "32 PCI Bus Clocks" `\.

Hodnoty:

 - ` "32 PCI Bus Clocks" ` = 32
 - ` "64 PCI Bus Clocks" ` = 64
 - ` "96 PCI Bus Clocks" ` = 96
 - ` "128 PCI Bus Clocks" ` = 128
 - ` "160 PCI Bus Clocks" ` = 160
 - ` "192 PCI Bus Clocks" ` = 192
 - ` "224 PCI Bus Clocks" ` = 224
 - ` "248 PCI Bus Clocks" ` = 248



*Type:*
null or one of “32 PCI Bus Clocks”, “64 PCI Bus Clocks”, “96 PCI Bus Clocks”, “128 PCI Bus Clocks”, “160 PCI Bus Clocks”, “192 PCI Bus Clocks”, “224 PCI Bus Clocks”, “248 PCI Bus Clocks”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-gen3-rxctlep-setting-0



**PCIe Gen3 RxCTLEp Setting 0** (menu PCIe Gen3 RxCTLEp Setting), ` Setup+0x304 `, 1 B\.

Napoveda BIOSu: The range of the setting is (0~15) This setting has to be specified basing on platform design and following the guideline\.

Tovarni hodnota: ` 8 `\.



*Type:*
null or integer between 0 and 15 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-gen3-rxctlep-setting-1



**PCIe Gen3 RxCTLEp Setting 1** (menu PCIe Gen3 RxCTLEp Setting), ` Setup+0x305 `, 1 B\.

Napoveda BIOSu: The range of the setting is (0~15) This setting has to be specified basing on platform design and following the guideline\.

Tovarni hodnota: ` 8 `\.



*Type:*
null or integer between 0 and 15 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-gen3-rxctlep-setting-2



**PCIe Gen3 RxCTLEp Setting 2** (menu PCIe Gen3 RxCTLEp Setting), ` Setup+0x306 `, 1 B\.

Napoveda BIOSu: The range of the setting is (0~15) This setting has to be specified basing on platform design and following the guideline\.

Tovarni hodnota: ` 8 `\.



*Type:*
null or integer between 0 and 15 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-gen3-rxctlep-setting-3



**PCIe Gen3 RxCTLEp Setting 3** (menu PCIe Gen3 RxCTLEp Setting), ` Setup+0x307 `, 1 B\.

Napoveda BIOSu: The range of the setting is (0~15) This setting has to be specified basing on platform design and following the guideline\.

Tovarni hodnota: ` 8 `\.



*Type:*
null or integer between 0 and 15 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-gen3-rxctlep-setting-4



**PCIe Gen3 RxCTLEp Setting 4** (menu PCIe Gen3 RxCTLEp Setting), ` Setup+0x308 `, 1 B\.

Napoveda BIOSu: The range of the setting is (0~15) This setting has to be specified basing on platform design and following the guideline\.

Tovarni hodnota: ` 8 `\.



*Type:*
null or integer between 0 and 15 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-gen3-rxctlep-setting-5



**PCIe Gen3 RxCTLEp Setting 5** (menu PCIe Gen3 RxCTLEp Setting), ` Setup+0x309 `, 1 B\.

Napoveda BIOSu: The range of the setting is (0~15) This setting has to be specified basing on platform design and following the guideline\.

Tovarni hodnota: ` 8 `\.



*Type:*
null or integer between 0 and 15 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-gen3-rxctlep-setting-6



**PCIe Gen3 RxCTLEp Setting 6** (menu PCIe Gen3 RxCTLEp Setting), ` Setup+0x30A `, 1 B\.

Napoveda BIOSu: The range of the setting is (0~15) This setting has to be specified basing on platform design and following the guideline\.

Tovarni hodnota: ` 8 `\.



*Type:*
null or integer between 0 and 15 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-gen3-rxctlep-setting-7



**PCIe Gen3 RxCTLEp Setting 7** (menu PCIe Gen3 RxCTLEp Setting), ` Setup+0x30B `, 1 B\.

Napoveda BIOSu: The range of the setting is (0~15) This setting has to be specified basing on platform design and following the guideline\.

Tovarni hodnota: ` 8 `\.



*Type:*
null or integer between 0 and 15 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-ltr-lock-pci-express-root-port-1



**PCIE LTR Lock** (menu PCI Express Root Port 1), ` Setup+0x124 `, 1 B\.

Napoveda BIOSu: PCIE LTR Configuration Lock\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-ltr-lock-pci-express-root-port-2



**PCIE LTR Lock** (menu PCI Express Root Port 2), ` Setup+0x125 `, 1 B\.

Napoveda BIOSu: PCIE LTR Configuration Lock\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-ltr-lock-pci-express-root-port-3



**PCIE LTR Lock** (menu PCI Express Root Port 3), ` Setup+0x126 `, 1 B\.

Napoveda BIOSu: PCIE LTR Configuration Lock\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-ltr-lock-pci-express-root-port-4



**PCIE LTR Lock** (menu PCI Express Root Port 4), ` Setup+0x127 `, 1 B\.

Napoveda BIOSu: PCIE LTR Configuration Lock\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-ltr-lock-pci-express-root-port-5



**PCIE LTR Lock** (menu PCI Express Root Port 5), ` Setup+0x128 `, 1 B\.

Napoveda BIOSu: PCIE LTR Configuration Lock\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-ltr-lock-pci-express-root-port-6



**PCIE LTR Lock** (menu PCI Express Root Port 6), ` Setup+0x129 `, 1 B\.

Napoveda BIOSu: PCIE LTR Configuration Lock\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-ltr-lock-pci-express-root-port-7



**PCIE LTR Lock** (menu PCI Express Root Port 7), ` Setup+0x12A `, 1 B\.

Napoveda BIOSu: PCIE LTR Configuration Lock\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-ltr-lock-pci-express-root-port-8



**PCIE LTR Lock** (menu PCI Express Root Port 8), ` Setup+0x12B `, 1 B\.

Napoveda BIOSu: PCIE LTR Configuration Lock\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-ltr-pci-express-root-port-1



**PCIE LTR** (menu PCI Express Root Port 1), ` Setup+0x11C `, 1 B\.

Napoveda BIOSu: PCIE Latency Reporting Enable/Disable\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-ltr-pci-express-root-port-2



**PCIE LTR** (menu PCI Express Root Port 2), ` Setup+0x11D `, 1 B\.

Napoveda BIOSu: PCIE Latency Reporting Enable/Disable\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-ltr-pci-express-root-port-3



**PCIE LTR** (menu PCI Express Root Port 3), ` Setup+0x11E `, 1 B\.

Napoveda BIOSu: PCIE Latency Reporting Enable/Disable\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-ltr-pci-express-root-port-4



**PCIE LTR** (menu PCI Express Root Port 4), ` Setup+0x11F `, 1 B\.

Napoveda BIOSu: PCIE Latency Reporting Enable/Disable\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-ltr-pci-express-root-port-5



**PCIE LTR** (menu PCI Express Root Port 5), ` Setup+0x120 `, 1 B\.

Napoveda BIOSu: PCIE Latency Reporting Enable/Disable\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-ltr-pci-express-root-port-6



**PCIE LTR** (menu PCI Express Root Port 6), ` Setup+0x121 `, 1 B\.

Napoveda BIOSu: PCIE Latency Reporting Enable/Disable\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-ltr-pci-express-root-port-7



**PCIE LTR** (menu PCI Express Root Port 7), ` Setup+0x122 `, 1 B\.

Napoveda BIOSu: PCIE Latency Reporting Enable/Disable\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-ltr-pci-express-root-port-8



**PCIE LTR** (menu PCI Express Root Port 8), ` Setup+0x123 `, 1 B\.

Napoveda BIOSu: PCIE Latency Reporting Enable/Disable\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-root-port-function-swapping



**PCIE Root Port Function Swapping** (menu PCI Express Configuration), ` Setup+0x099 `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express PCI Express Root Port Function Swapping\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-slot-device-power-off



**PCIE Slot Device Power-off** (menu Platform Misc Configuration), ` Setup+0x406 `, 1 B\.

Napoveda BIOSu: Delay after removing Core power

Tovarni hodnota: ` 10 `\.



*Type:*
null or integer between 0 and 10 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-slot-device-power-on



**PCIE Slot Device Power-on** (menu Platform Misc Configuration), ` Setup+0x405 `, 1 B\.

Napoveda BIOSu: Delay between applying core power and Deasserting PERST\#

Tovarni hodnota: ` 100 `\.



*Type:*
null or integer between 0 and 100 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-speed-pci-express-root-port-1



**PCIe Speed** (menu PCI Express Root Port 1), ` Setup+0x10C `, 1 B\.

Rychlost linky korenoveho portu PCIe 1\. (manual str\. 45)

Napoveda BIOSu: Select PCI Express port speed\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0: nejvyssi mozna
 - ` "Gen1" ` = 1: 2,5 GT/s
 - ` "Gen2" ` = 2: 5 GT/s



*Type:*
null or one of “Auto”, “Gen1”, “Gen2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-speed-pci-express-root-port-2



**PCIe Speed** (menu PCI Express Root Port 2), ` Setup+0x10D `, 1 B\.

Rychlost linky korenoveho portu PCIe 2\. (manual str\. 45)

Napoveda BIOSu: Select PCI Express port speed\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0: nejvyssi mozna
 - ` "Gen1" ` = 1: 2,5 GT/s
 - ` "Gen2" ` = 2: 5 GT/s



*Type:*
null or one of “Auto”, “Gen1”, “Gen2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-speed-pci-express-root-port-3



**PCIe Speed** (menu PCI Express Root Port 3), ` Setup+0x10E `, 1 B\.

Rychlost linky korenoveho portu PCIe 3\. (manual str\. 45)

Napoveda BIOSu: Select PCI Express port speed\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0: nejvyssi mozna
 - ` "Gen1" ` = 1: 2,5 GT/s
 - ` "Gen2" ` = 2: 5 GT/s



*Type:*
null or one of “Auto”, “Gen1”, “Gen2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-speed-pci-express-root-port-4



**PCIe Speed** (menu PCI Express Root Port 4), ` Setup+0x10F `, 1 B\.

Rychlost linky korenoveho portu PCIe 4\. (manual str\. 45)

Napoveda BIOSu: Select PCI Express port speed\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0: nejvyssi mozna
 - ` "Gen1" ` = 1: 2,5 GT/s
 - ` "Gen2" ` = 2: 5 GT/s



*Type:*
null or one of “Auto”, “Gen1”, “Gen2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-speed-pci-express-root-port-5



**PCIe Speed** (menu PCI Express Root Port 5), ` Setup+0x110 `, 1 B\.

Rychlost linky korenoveho portu PCIe 5\. (manual str\. 45)

Napoveda BIOSu: Select PCI Express port speed\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0: nejvyssi mozna
 - ` "Gen1" ` = 1: 2,5 GT/s
 - ` "Gen2" ` = 2: 5 GT/s



*Type:*
null or one of “Auto”, “Gen1”, “Gen2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-speed-pci-express-root-port-6



**PCIe Speed** (menu PCI Express Root Port 6), ` Setup+0x111 `, 1 B\.

Rychlost linky korenoveho portu PCIe 6\. (manual str\. 45)

Napoveda BIOSu: Select PCI Express port speed\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0: nejvyssi mozna
 - ` "Gen1" ` = 1: 2,5 GT/s
 - ` "Gen2" ` = 2: 5 GT/s



*Type:*
null or one of “Auto”, “Gen1”, “Gen2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-speed-pci-express-root-port-7



**PCIe Speed** (menu PCI Express Root Port 7), ` Setup+0x112 `, 1 B\.

Rychlost linky korenoveho portu PCIe 7\. (manual str\. 45)

Napoveda BIOSu: Select PCI Express port speed\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0: nejvyssi mozna
 - ` "Gen1" ` = 1: 2,5 GT/s
 - ` "Gen2" ` = 2: 5 GT/s



*Type:*
null or one of “Auto”, “Gen1”, “Gen2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-speed-pci-express-root-port-8



**PCIe Speed** (menu PCI Express Root Port 8), ` Setup+0x113 `, 1 B\.

Rychlost linky korenoveho portu PCIe 8\. (manual str\. 45)

Napoveda BIOSu: Select PCI Express port speed\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0: nejvyssi mozna
 - ` "Gen1" ` = 1: 2,5 GT/s
 - ` "Gen2" ` = 2: 5 GT/s



*Type:*
null or one of “Auto”, “Gen1”, “Gen2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-usb-glitch-w-a



**PCIe-USB Glitch W/A** (menu PCI Express Configuration), ` Setup+0x097 `, 1 B\.

Obezlicka pro vadna USB zarizeni pripojena za porty PCIe/PEG\. (manual str\. 45)

Napoveda BIOSu: PCIe-USB Glitch W/A for bad USB device(s) connected behind PCIE/PEG Port\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-wake



**PCIE Wake** (menu bez titulku), ` Setup+0x082 `, 1 B\.

Napoveda BIOSu: Enable or disable PCIe device to wake the system\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-wake-from-deepsx



**PCIE Wake From DeepSx** (menu PCH-IO Configuration), ` Setup+0x088 `, 1 B\.

Napoveda BIOSu: Wake from DeepSx by the assertion of PCIE\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-wake-from-s5



**PCIE Wake From S5** (menu PCH-IO Configuration), ` Setup+0x2A0 `, 1 B\.

Zarizeni PCIe smi probudit stroj z vypnuteho stavu S5\. (manual str\. 44)

Napoveda BIOSu: Enable or disable PCIE to wake the system from S5\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.peci-access-method



**PECI Access Method** (menu Platform Misc Configuration), ` Setup+0x422 `, 1 B\.

Napoveda BIOSu: PECI Access Method is Direct I/O or ACPI

Tovarni hodnota: ` "Direct I/O" `\.

Hodnoty:

 - ` "Direct I/O" ` = 0
 - ` "ACPI" ` = 1



*Type:*
null or one of “Direct I/O”, “ACPI”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.peci-injected-temperature



**PECI Injected Temperature** (menu Memory Thermal Configuration), ` Setup+0x347 `, 1 B\.

Napoveda BIOSu: Enable or disable memory temperatures to be injected to the processor via PECI\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.peg-gen3-equalization



**PEG Gen3 Equalization** (menu NB PCIe Configuration), ` Setup+0x2C5 `, 1 B\.

Napoveda BIOSu: Perform PEG Gen3 Equalization steps

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.peg-lane-numbar-for-test



**PEG Lane numbar for Test** (menu NB PCIe Configuration), ` Setup+0x2D3 `, 1 B\.

Napoveda BIOSu: PEG Lane number for RxCEM Loopback mode (0~15)

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 15 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.peg-rxcem-loopback-mode



**PEG RxCEM LoopBack Mode** (menu NB PCIe Configuration), ` Setup+0x2D2 `, 1 B\.

Napoveda BIOSu: Enabled/Disabled PEG RxCEM Loopback Mode

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.peg0-aspm



**PEG0 - ASPM** (menu NB PCIe Configuration), ` Setup+0x2B9 `, 1 B\.

Napoveda BIOSu: Control ASPM support for the PEG Device\.  This has no effect if PEG is not the currently active device\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "ASPM L0s" ` = 1
 - ` "ASPM L1" ` = 2
 - ` "ASPM L0sL1" ` = 3
 - ` "Auto" ` = 4



*Type:*
null or one of “Disabled”, “ASPM L0s”, “ASPM L1”, “ASPM L0sL1”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.peg0-de-emphasis-control



**PEG0 De-emphasis Control** (menu NB PCIe Configuration), ` Setup+0x2BF `, 1 B\.

Napoveda BIOSu: PEG0:Configure the De-emphasis control on PEG

Tovarni hodnota: ` "-3.5 dB" `\.

Hodnoty:

 - ` "-6 dB" ` = 0
 - ` "-3.5 dB" ` = 1



*Type:*
null or one of “-6 dB”, “-3\.5 dB”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.peg0-gen-x



**PEG0 - Gen X** (menu NB PCIe Configuration), ` Setup+0x343 `, 1 B\.

Napoveda BIOSu: Configure PEG0 B0:D1:F0 Gen1-Gen3

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0
 - ` "Gen1" ` = 1
 - ` "Gen2" ` = 2
 - ` "Gen3" ` = 3



*Type:*
null or one of “Auto”, “Gen1”, “Gen2”, “Gen3”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.peg1-aspm



**PEG1 - ASPM** (menu NB PCIe Configuration), ` Setup+0x2BA `, 1 B\.

Napoveda BIOSu: Control ASPM support for the PEG Device\.  This has no effect if PEG is not the currently active device\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "ASPM L0s" ` = 1
 - ` "ASPM L1" ` = 2
 - ` "ASPM L0sL1" ` = 3
 - ` "Auto" ` = 4



*Type:*
null or one of “Disabled”, “ASPM L0s”, “ASPM L1”, “ASPM L0sL1”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.peg1-de-emphasis-control



**PEG1 De-emphasis Control** (menu NB PCIe Configuration), ` Setup+0x2C0 `, 1 B\.

Napoveda BIOSu: PEG1:Configure the De-emphasis control on PEG

Tovarni hodnota: ` "-3.5 dB" `\.

Hodnoty:

 - ` "-6 dB" ` = 0
 - ` "-3.5 dB" ` = 1



*Type:*
null or one of “-6 dB”, “-3\.5 dB”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.peg1-gen-x



**PEG1 - Gen X** (menu NB PCIe Configuration), ` Setup+0x344 `, 1 B\.

Napoveda BIOSu: Configure PEG1 B0:D1:F1 Gen1-Gen3

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0
 - ` "Gen1" ` = 1
 - ` "Gen2" ` = 2
 - ` "Gen3" ` = 3



*Type:*
null or one of “Auto”, “Gen1”, “Gen2”, “Gen3”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.peg2-aspm



**PEG2 - ASPM** (menu NB PCIe Configuration), ` Setup+0x2BB `, 1 B\.

Napoveda BIOSu: Control ASPM support for the PEG Device\.  This has no effect if PEG is not the currently active device\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "ASPM L0s" ` = 1
 - ` "ASPM L1" ` = 2
 - ` "ASPM L0sL1" ` = 3
 - ` "Auto" ` = 4



*Type:*
null or one of “Disabled”, “ASPM L0s”, “ASPM L1”, “ASPM L0sL1”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.peg2-de-emphasis-control



**PEG2 De-emphasis Control** (menu NB PCIe Configuration), ` Setup+0x2C1 `, 1 B\.

Napoveda BIOSu: PEG2:Configure the De-emphasis control on PEG

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1
 - ` "Auto" ` = 2



*Type:*
null or one of “Disabled”, “Enabled”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.peg2-gen-x



**PEG2 - Gen X** (menu NB PCIe Configuration), ` Setup+0x345 `, 1 B\.

Napoveda BIOSu: Configure PEG2 B0:D1:F2 Gen1-Gen3

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0
 - ` "Gen1" ` = 1
 - ` "Gen2" ` = 2
 - ` "Gen3" ` = 3



*Type:*
null or one of “Auto”, “Gen1”, “Gen2”, “Gen3”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pending-operation



**Pending operation** (menu Trusted Computing), ` Setup+0x021 `, 1 B\.

Napoveda BIOSu: Schedule an Operation for the Security Device\. NOTE: Your Computer will reboot during restart in order to change State of Security Device\.

Tovarni hodnota: ` "None" `\.

Hodnoty:

 - ` "None" ` = 0
 - ` "TPM Clear" ` = 5
 - ` "Enable Take Ownership" ` = 8
 - ` "Disable Take Ownership" ` = 9



*Type:*
null or one of “None”, “TPM Clear”, “Enable Take Ownership”, “Disable Take Ownership”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pep-gfx-support



**PEP Gfx Support** (menu Platform Misc Configuration), ` Setup+0x415 `, 1 B\.

Napoveda BIOSu: RTD3 PEP device support\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pep-sata-support



**PEP Sata Support** (menu Platform Misc Configuration), ` Setup+0x416 `, 1 B\.

Napoveda BIOSu: RTD3 PEP device support\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.perr-generation



**PERR\# Generation** (menu PCI Subsystem Settings), ` Setup+0x003 `, 1 B\.

Zda chyba parity na PCI vyvola signal PERR\#\. (manual str\. 25)

Napoveda BIOSu: Enables or Disables PCI Device to Generate PERR\#\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pet-progress



**PET Progress** (menu AMT Configuration), ` Setup+0x3DE `, 1 B\.

Zda se posilaji udalosti PET o prubehu startu\. (manual str\. 34)

Napoveda BIOSu: User can Enable/Disable PET Events progress to recieve PET events or not\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.platform-power-limit-lock



**Platform power limit lock** (menu CPU Configuration), ` Setup+0x079 `, 1 B\.

Napoveda BIOSu: When enabled, PLATFORM_POWER_LIMIT MSR will be locked and a reset will be required to unlock the register\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pme-sci-pci-express-root-port-1



**PME SCI** (menu PCI Express Root Port 1), ` Setup+0x0FC `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express PME SCI\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pme-sci-pci-express-root-port-2



**PME SCI** (menu PCI Express Root Port 2), ` Setup+0x0FD `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express PME SCI\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pme-sci-pci-express-root-port-3



**PME SCI** (menu PCI Express Root Port 3), ` Setup+0x0FE `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express PME SCI\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pme-sci-pci-express-root-port-4



**PME SCI** (menu PCI Express Root Port 4), ` Setup+0x0FF `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express PME SCI\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pme-sci-pci-express-root-port-5



**PME SCI** (menu PCI Express Root Port 5), ` Setup+0x100 `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express PME SCI\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pme-sci-pci-express-root-port-6



**PME SCI** (menu PCI Express Root Port 6), ` Setup+0x101 `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express PME SCI\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pme-sci-pci-express-root-port-7



**PME SCI** (menu PCI Express Root Port 7), ` Setup+0x102 `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express PME SCI\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pme-sci-pci-express-root-port-8



**PME SCI** (menu PCI Express Root Port 8), ` Setup+0x103 `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express PME SCI\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.port-0



**Port 0** (menu SATA Configuration), ` Setup+0x1DB `, 1 B\.

Zapne nebo vypne port SATA 0\. (manual str\. 31)

Napoveda BIOSu: Enable or Disable SATA Port

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.port-1



**Port 1** (menu SATA Configuration), ` Setup+0x1DC `, 1 B\.

Zapne nebo vypne port SATA 1\. (manual str\. 31)

Napoveda BIOSu: Enable or Disable SATA Port

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.port-2



**Port 2** (menu SATA Configuration), ` Setup+0x1DD `, 1 B\.

Zapne nebo vypne port SATA 2\. (manual str\. 31)

Napoveda BIOSu: Enable or Disable SATA Port

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.port-3



**Port 3** (menu SATA Configuration), ` Setup+0x1DE `, 1 B\.

Zapne nebo vypne port SATA 3\. (manual str\. 31)

Napoveda BIOSu: Enable or Disable SATA Port

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.port-4



**Port 4** (menu SATA Configuration), ` Setup+0x1DF `, 1 B\.

Zapne nebo vypne port SATA 4\. (manual str\. 31)

Napoveda BIOSu: Enable or Disable SATA Port

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.port-5

**Port 5** (menu SATA Configuration), ` Setup+0x1E0 `, 1 B\.

Zapne nebo vypne port SATA 5\. (manual str\. 31)

Napoveda BIOSu: Enable or Disable SATA Port

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.port-80h-redirection



**Port 80h Redirection** (menu PCH-IO Configuration), ` Setup+0x19F `, 1 B\.

Napoveda BIOSu: Control where the Port 80h cycles are sent\.

Tovarni hodnota: ` "LPC Bus" `\.

Hodnoty:

 - ` "LPC Bus" ` = 0
 - ` "PCIE Bus" ` = 1



*Type:*
null or one of “LPC Bus”, “PCIE Bus”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.post-report



**Post Report** (menu Info Report Configuration), ` Setup+0x3E6 `, 1 B\.

Napoveda BIOSu: Post Report Support Enabled/Disabled

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.power-down-mode-0x33c



**Power Down Mode** (menu Memory Configuration), ` Setup+0x33C `, 1 B\.

Napoveda BIOSu: Power Down Mode Control\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "No Power Down" ` = 0
 - ` "APD" ` = 1
 - ` "PPD" ` = 2
 - ` "PPD-DLLoff" ` = 6
 - ` "Auto" ` = 255



*Type:*
null or one of “No Power Down”, “APD”, “PPD”, “PPD-DLLoff”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.power-down-mode-0x33d



**Power Down Mode** (menu Memory Configuration), ` Setup+0x33D `, 1 B\.

Napoveda BIOSu: Power Down Mode Control\.

Tovarni hodnota: ` "PPD" `\.

Hodnoty:

 - ` "No Power Down" ` = 0
 - ` "APD" ` = 1
 - ` "PPD" ` = 2
 - ` "APD-PPD" ` = 3



*Type:*
null or one of “No Power Down”, “APD”, “PPD”, “APD-PPD”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.power-participant



**Power participant** (menu DPTF Configuration), ` Setup+0x461 `, 1 B\.

Napoveda BIOSu: Enable/Disable the Power participant\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.power-policy



**Power Policy** (menu DPTF Configuration), ` Setup+0x462 `, 1 B\.

Napoveda BIOSu: Enable/Disable the Power Policy\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.powerdown-energy-ch0dimm0



**PowerDown Energy Ch0Dimm0** (menu Dram Power Meter), ` Setup+0x379 `, 1 B\.

Napoveda BIOSu: PowerDown Energy Consumed w/dimm idle/cke off, range\[63;0]\.

Tovarni hodnota: ` 6 `\.



*Type:*
null or integer between 0 and 63 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.powerdown-energy-ch0dimm1



**PowerDown Energy Ch0Dimm1** (menu Dram Power Meter), ` Setup+0x378 `, 1 B\.

Napoveda BIOSu: PowerDown Energy Consumed w/dimm idle/cke off, range\[63;0]\.

Tovarni hodnota: ` 6 `\.



*Type:*
null or integer between 0 and 63 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.powerdown-energy-ch1dimm0



**PowerDown Energy Ch1Dimm0** (menu Dram Power Meter), ` Setup+0x383 `, 1 B\.

Napoveda BIOSu: PowerDown Energy Consumed w/dimm idle/cke off, range\[63;0]\.

Tovarni hodnota: ` 6 `\.



*Type:*
null or integer between 0 and 63 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.powerdown-energy-ch1dimm1



**PowerDown Energy Ch1Dimm1** (menu Dram Power Meter), ` Setup+0x382 `, 1 B\.

Napoveda BIOSu: PowerDown Energy Consumed w/dimm idle/cke off, range\[63;0]\.

Tovarni hodnota: ` 6 `\.



*Type:*
null or integer between 0 and 63 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ppcc-step-size



**PPCC Step Size** (menu DPTF Configuration), ` Setup+0x452 `, 4 B\.

Napoveda BIOSu: Step size for Turbo power Limit (RAPL) control\.

Tovarni hodnota: ` "1.0 Watts" `\.

Hodnoty:

 - ` "0.5 Watts" ` = 500
 - ` "1.0 Watts" ` = 1000
 - ` "1.5 Watts" ` = 1500
 - ` "2.0 Watts" ` = 2000



*Type:*
null or one of “0\.5 Watts”, “1\.0 Watts”, “1\.5 Watts”, “2\.0 Watts”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.prefetchable-memory-alignment-0x18c



**Prefetchable Memory Alignment** (menu bez titulku), ` Setup+0x18C `, 1 B\.

Napoveda BIOSu: Prefetchable Memory Alignment (0 - 31 bits)

Tovarni hodnota: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.prefetchable-memory-alignment-0x18d



**Prefetchable Memory Alignment** (menu bez titulku), ` Setup+0x18D `, 1 B\.

Napoveda BIOSu: Prefetchable Memory Alignment (0 - 31 bits)

Tovarni hodnota: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.prefetchable-memory-alignment-0x18e



**Prefetchable Memory Alignment** (menu bez titulku), ` Setup+0x18E `, 1 B\.

Napoveda BIOSu: Prefetchable Memory Alignment (0 - 31 bits)

Tovarni hodnota: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.prefetchable-memory-alignment-0x18f



**Prefetchable Memory Alignment** (menu bez titulku), ` Setup+0x18F `, 1 B\.

Napoveda BIOSu: Prefetchable Memory Alignment (0 - 31 bits)

Tovarni hodnota: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.prefetchable-memory-alignment-0x190



**Prefetchable Memory Alignment** (menu bez titulku), ` Setup+0x190 `, 1 B\.

Napoveda BIOSu: Prefetchable Memory Alignment (0 - 31 bits)

Tovarni hodnota: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.prefetchable-memory-alignment-0x191



**Prefetchable Memory Alignment** (menu bez titulku), ` Setup+0x191 `, 1 B\.

Napoveda BIOSu: Prefetchable Memory Alignment (0 - 31 bits)

Tovarni hodnota: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.prefetchable-memory-alignment-0x192



**Prefetchable Memory Alignment** (menu bez titulku), ` Setup+0x192 `, 1 B\.

Napoveda BIOSu: Prefetchable Memory Alignment (0 - 31 bits)

Tovarni hodnota: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.prefetchable-memory-alignment-0x193



**Prefetchable Memory Alignment** (menu bez titulku), ` Setup+0x193 `, 1 B\.

Napoveda BIOSu: Prefetchable Memory Alignment (0 - 31 bits)

Tovarni hodnota: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.prefetchable-memory-pci-express-root-port-1



**Prefetchable Memory** (menu PCI Express Root Port 1), ` Setup+0x17C `, 2 B\.

Napoveda BIOSu: Prefetchable Memory Range for this Root Bridge\.

Tovarni hodnota: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.prefetchable-memory-pci-express-root-port-2



**Prefetchable Memory** (menu PCI Express Root Port 2), ` Setup+0x17E `, 2 B\.

Napoveda BIOSu: Prefetchable Memory Range for this Root Bridge\.

Tovarni hodnota: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.prefetchable-memory-pci-express-root-port-3



**Prefetchable Memory** (menu PCI Express Root Port 3), ` Setup+0x180 `, 2 B\.

Napoveda BIOSu: Prefetchable Memory Range for this Root Bridge\.

Tovarni hodnota: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.prefetchable-memory-pci-express-root-port-4



**Prefetchable Memory** (menu PCI Express Root Port 4), ` Setup+0x182 `, 2 B\.

Napoveda BIOSu: Prefetchable Memory Range for this Root Bridge\.

Tovarni hodnota: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.prefetchable-memory-pci-express-root-port-5



**Prefetchable Memory** (menu PCI Express Root Port 5), ` Setup+0x184 `, 2 B\.

Napoveda BIOSu: Prefetchable Memory Range for this Root Bridge\.

Tovarni hodnota: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.prefetchable-memory-pci-express-root-port-6



**Prefetchable Memory** (menu PCI Express Root Port 6), ` Setup+0x186 `, 2 B\.

Napoveda BIOSu: Prefetchable Memory Range for this Root Bridge\.

Tovarni hodnota: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.prefetchable-memory-pci-express-root-port-7



**Prefetchable Memory** (menu PCI Express Root Port 7), ` Setup+0x188 `, 2 B\.

Napoveda BIOSu: Prefetchable Memory Range for this Root Bridge\.

Tovarni hodnota: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.prefetchable-memory-pci-express-root-port-8



**Prefetchable Memory** (menu PCI Express Root Port 8), ` Setup+0x18A `, 2 B\.

Napoveda BIOSu: Prefetchable Memory Range for this Root Bridge\.

Tovarni hodnota: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.preset-search-dwell-time



**Preset Search Dwell Time** (menu NB PCIe Configuration), ` Setup+0x2C9 `, 2 B\.

Napoveda BIOSu: PEG Gen3 Preset Search Dwell Time in \[ms]\.

Tovarni hodnota: ` 1000 `\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.primary-display



**Primary Display** (menu Graphics Configuration), ` Setup+0x31E `, 1 B\.

Ktera grafika bude primarni\. (manual str\. 41)

Napoveda BIOSu: Select which of IGFX/PEG/PCI Graphics device should be Primary Display Or select SG for Switchable Gfx\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "IGFX" ` = 0: integrovana
 - ` "PEG" ` = 1: karta v PEG slotu
 - ` "PCIE" ` = 2: karta v PCIe slotu
 - ` "Auto" ` = 3: automaticky



*Type:*
null or one of “IGFX”, “PEG”, “PCIE”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.primary-pcie



**Primary PCIE** (menu Graphics Configuration), ` Setup+0x320 `, 1 B\.

Napoveda BIOSu: Select PCIE0/PCIE1/PCIE2/PCIE3/PCIE4/PCIE5/PCIE6/PCIE7 Graphics device should be Primary PCIE\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0
 - ` "PCIE1" ` = 1
 - ` "PCIE2" ` = 2
 - ` "PCIE3" ` = 3
 - ` "PCIE4" ` = 4
 - ` "PCIE5" ` = 5
 - ` "PCIE6" ` = 6
 - ` "PCIE7" ` = 7



*Type:*
null or one of “Auto”, “PCIE1”, “PCIE2”, “PCIE3”, “PCIE4”, “PCIE5”, “PCIE6”, “PCIE7”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.primary-peg



**Primary PEG** (menu Graphics Configuration), ` Setup+0x31F `, 1 B\.

Napoveda BIOSu: Select PEG0/PEG1/PEG2/PEG3 Graphics device should be Primary PEG\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Auto" ` = 0
 - ` "PEG11" ` = 1
 - ` "PEG12" ` = 2



*Type:*
null or one of “Auto”, “PEG11”, “PEG12”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.processor



**Processor** (menu DPTF Configuration), ` Setup+0x42F `, 1 B\.

Napoveda BIOSu: Enable/Disable Processor Thermal Device\.

Tovarni hodnota: ` "SA Thermal Device" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "SA Thermal Device" ` = 1
 - ` "CPU Thermal Device" ` = 2



*Type:*
null or one of “Disabled”, “SA Thermal Device”, “CPU Thermal Device”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.program-pcie-aspm-after-oprom



**Program PCIe ASPM after OpROM** (menu NB PCIe Configuration), ` Setup+0x30C `, 1 B\.

Napoveda BIOSu: Enabled: PCIe ASPM will be programmed after OpROM\. Disabled: PCIe ASPM will be programmed before OpROM\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ps2-devices-support



**PS2 Devices Support** (menu Boot), ` Setup+0x01D `, 1 B\.

Napoveda BIOSu: If Disabled, PS2 devices will be skipped\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ptid-support



**PTID Support** (menu Platform Misc Configuration), ` Setup+0x421 `, 1 B\.

Napoveda BIOSu: PTID SSDT table will be loaded if enabled\.

Tovarni hodnota: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.putty-keypad-0x487



**Putty KeyPad** (menu bez titulku), ` Setup+0x487 `, 1 B\.

Napoveda BIOSu: Select FunctionKey and KeyPad on Putty\.

Tovarni hodnota: ` "VT100" `\.

Hodnoty:

 - ` "VT100" ` = 1
 - ` "LINUX" ` = 2
 - ` "XTERMR6" ` = 4
 - ` "SCO" ` = 8
 - ` "ESCN" ` = 16
 - ` "VT400" ` = 32



*Type:*
null or one of “VT100”, “LINUX”, “XTERMR6”, “SCO”, “ESCN”, “VT400”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.putty-keypad-com0



**Putty KeyPad** (menu COM0), ` Setup+0x486 `, 1 B\.

Napoveda BIOSu: Select FunctionKey and KeyPad on Putty\.

Tovarni hodnota: ` "VT100" `\.

Hodnoty:

 - ` "VT100" ` = 1
 - ` "LINUX" ` = 2
 - ` "XTERMR6" ` = 4
 - ` "SCO" ` = 8
 - ` "ESCN" ` = 16
 - ` "VT400" ` = 32



*Type:*
null or one of “VT100”, “LINUX”, “XTERMR6”, “SCO”, “ESCN”, “VT400”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pwd-authentication



**Pwd Authentication** (menu bez titulku), ` Setup+0x029 `, 1 B\.

Napoveda BIOSu: Determines whether state change of security device requires Password Authentication

Tovarni hodnota: ` "Disable" `\.

Hodnoty:

 - ` "Disable" ` = 0
 - ` "Enable" ` = 1



*Type:*
null or one of “Disable”, “Enable”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.quiet-boot



**Quiet Boot** (menu Boot), ` AMITSESetup+0x050 `, 1 B\.

Misto hlasek POST se zobrazi logo vyrobce\. (manual str\. 48)

Napoveda BIOSu: Enables or disables Quiet Boot option

Tovarni hodnota: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.raid0



**RAID0** (menu Software Feature Mask Configuration), ` Setup+0x213 `, 1 B\.

Napoveda BIOSu: Enable or disable RAID0 feature\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.raid1



**RAID1** (menu Software Feature Mask Configuration), ` Setup+0x214 `, 1 B\.

Napoveda BIOSu: Enable or disable RAID1 feature\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.raid10



**RAID10** (menu Software Feature Mask Configuration), ` Setup+0x215 `, 1 B\.

Napoveda BIOSu: Enable or disable RAID10 feature\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.raid5



**RAID5** (menu Software Feature Mask Configuration), ` Setup+0x216 `, 1 B\.

Napoveda BIOSu: Enable or disable RAID5 feature\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rapidstart-display-save-restore



**RapidStart Display Save/Restore** (menu Intel® Rapid Start Technology), ` Setup+0x3C1 `, 1 B\.

Napoveda BIOSu: RapidStart Display Save/Restore

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rapidstart-display-type



**RapidStart Display Type** (menu Intel® Rapid Start Technology), ` Setup+0x3C2 `, 1 B\.

Napoveda BIOSu: RapidStart Display Type

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rapl-pl-1-enable



**RAPL PL 1 Enable** (menu Memory RAPL), ` Setup+0x363 `, 1 B\.

Napoveda BIOSu: Enable or disable RAPL PL 1\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rapl-pl-1-power



**RAPL PL 1 Power** (menu Memory RAPL), ` Setup+0x364 `, 2 B\.

Napoveda BIOSu: Range\[0;2^14-1]= \[2047\.875;0] in W\.

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 16383 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rapl-pl-1-windowx



**RAPL PL 1 WindowX** (menu Memory RAPL), ` Setup+0x361 `, 1 B\.

Napoveda BIOSu: Power PL 1 time window X value, (1/1024)\*(1+(x/4))\*(2^y)(0=Def)

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 3 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rapl-pl-1-windowy



**RAPL PL 1 WindowY** (menu Memory RAPL), ` Setup+0x362 `, 1 B\.

Napoveda BIOSu: Power PL 1 time window Y value, (1/1024)\*(1+(x/4))\*(2^y)(0=Def)

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rapl-pl-2-enable



**RAPL PL 2 Enable** (menu Memory RAPL), ` Setup+0x35E `, 1 B\.

Napoveda BIOSu: Enable or disable RAPL PL 2\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rapl-pl-2-power



**RAPL PL 2 Power** (menu Memory RAPL), ` Setup+0x35F `, 2 B\.

Napoveda BIOSu: Range\[0;2^14-1]= \[2047\.875;0] in W\.

Tovarni hodnota: ` 222 `\.



*Type:*
null or integer between 0 and 16383 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rapl-pl-2-windowx



**RAPL PL 2 WindowX** (menu Memory RAPL), ` Setup+0x35C `, 1 B\.

Napoveda BIOSu: Power PL 2 time window X value, (1/1024)\*(1+(x/4))\*(2^y)(0=Def)

Tovarni hodnota: ` 1 `\.



*Type:*
null or integer between 0 and 3 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rapl-pl-2-windowy



**RAPL PL 2 WindowY** (menu Memory RAPL), ` Setup+0x35D `, 1 B\.

Napoveda BIOSu: Power PL 2 time window Y value, (1/1024)\*(1+(x/4))\*(2^y)(0=Def)

Tovarni hodnota: ` 10 `\.



*Type:*
null or integer between 0 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rapl-pl-lock



**RAPL PL Lock** (menu Memory RAPL), ` Setup+0x35B `, 1 B\.

Napoveda BIOSu: Enable or disable lock Rapl Limit register\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rapl-power-floor-ch0



**RAPL Power Floor Ch0** (menu Memory RAPL), ` Setup+0x35A `, 1 B\.

Napoveda BIOSu: Power budget, range\[255;0], (0= 5\.3W Def)

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rapl-power-floor-ch1



**RAPL Power Floor Ch1** (menu Memory RAPL), ` Setup+0x359 `, 1 B\.

Napoveda BIOSu: Power budget, range\[255;0], (0= 5\.3W Def)

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rc6-deep-rc6



**RC6+(Deep RC6)** (menu bez titulku), ` Setup+0x2A9 `, 1 B\.

Napoveda BIOSu: Check to enable Deep RC6 (RC6+) support\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rc6-render-standby



**RC6(Render Standby)** (menu GT - Power Management Control), ` Setup+0x2A8 `, 1 B\.

Napoveda BIOSu: Check to enable render standby support\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.read-energy-ch0dimm0



**Read Energy Ch0Dimm0** (menu Dram Power Meter), ` Setup+0x37D `, 1 B\.

Napoveda BIOSu: Read Energy Contribution, range\[255;0]\.

Tovarni hodnota: ` 212 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.read-energy-ch0dimm1



**Read Energy Ch0Dimm1** (menu Dram Power Meter), ` Setup+0x37C `, 1 B\.

Napoveda BIOSu: Read Energy Contribution, range\[255;0]\.

Tovarni hodnota: ` 212 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.read-energy-ch1dimm0



**Read Energy Ch1Dimm0** (menu Dram Power Meter), ` Setup+0x387 `, 1 B\.

Napoveda BIOSu: Read Energy Contribution, range\[255;0]\.

Tovarni hodnota: ` 212 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.read-energy-ch1dimm1



**Read Energy Ch1Dimm1** (menu Dram Power Meter), ` Setup+0x386 `, 1 B\.

Napoveda BIOSu: Read Energy Contribution, range\[255;0]\.

Tovarni hodnota: ` 212 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.recorder-mode-0x481



**Recorder Mode** (menu bez titulku), ` Setup+0x481 `, 1 B\.

Napoveda BIOSu: On this mode enabled only text will be send\. This is to capture Terminal data\.

Tovarni hodnota: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.recorder-mode-com0



**Recorder Mode** (menu COM0), ` Setup+0x480 `, 1 B\.

Napoveda BIOSu: On this mode enabled only text will be send\. This is to capture Terminal data\.

Tovarni hodnota: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.redirection-after-bios-post-0x489



**Redirection After BIOS POST** (menu bez titulku), ` Setup+0x489 `, 1 B\.

Zda presmerovani bezi i po POST\.

Napoveda BIOSu: The Settings specify if BootLoader is selected than Legacy console redirection is disabled before booting to Legacy OS\. Default value is Always Enable which means Legaacy console Redirection is enabled for Legacy OS\.

Tovarni hodnota: ` "Always Enable" `\.

Hodnoty:

 - ` "Always Enable" ` = 0: stale
 - ` "BootLoader" ` = 1: jen do spusteni zavadece



*Type:*
null or one of “Always Enable”, “BootLoader”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.redirection-after-bios-post-com0



**Redirection After BIOS POST** (menu COM0), ` Setup+0x488 `, 1 B\.

Zda presmerovani bezi i po POST\.

Napoveda BIOSu: The Settings specify if BootLoader is selected than Legacy console redirection is disabled before booting to Legacy OS\. Default value is Always Enable which means Legaacy console Redirection is enabled for Legacy OS\.

Tovarni hodnota: ` "Always Enable" `\.

Hodnoty:

 - ` "Always Enable" ` = 0: stale
 - ` "BootLoader" ` = 1: jen do spusteni zavadece



*Type:*
null or one of “Always Enable”, “BootLoader”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.refresh-2x-mode



**Refresh 2x Mode** (menu Memory Power and Thermal Throttling), ` Setup+0x354 `, 1 B\.

Napoveda BIOSu: Select 2x Refresh mode\.

Tovarni hodnota: ` "Always" `\.

Hodnoty:

 - ` "Always" ` = 1
 - ` "Hot only" ` = 2



*Type:*
null or one of “Always”, “Hot only”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.refresh-2x-support



**Refresh 2x Support** (menu Memory Power and Thermal Throttling), ` Setup+0x353 `, 1 B\.

Napoveda BIOSu: Enable or disable Refresh 2x support\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.relaxed-ordering



**Relaxed Ordering** (menu PCI Express Settings), ` Setup+0x005 `, 1 B\.

Povoli zarizenim PCIe volnejsi poradi transakci (muze zrychlit prenosy)\. (manual str\. 26)

Napoveda BIOSu: Enables or Disables PCI Express Device Relaxed Ordering\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reserved-i-o-pci-express-root-port-1



**Reserved I/O** (menu PCI Express Root Port 1), ` Setup+0x194 `, 1 B\.

Napoveda BIOSu: Reserved I/O (4K/8K/12K/16K/…/48K) Range for this Root Bridge\.

Tovarni hodnota: ` 4 `\.



*Type:*
null or integer between 4 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reserved-i-o-pci-express-root-port-2



**Reserved I/O** (menu PCI Express Root Port 2), ` Setup+0x195 `, 1 B\.

Napoveda BIOSu: Reserved I/O (4K/8K/12K/16K/…/48K) Range for this Root Bridge\.

Tovarni hodnota: ` 4 `\.



*Type:*
null or integer between 4 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reserved-i-o-pci-express-root-port-3



**Reserved I/O** (menu PCI Express Root Port 3), ` Setup+0x196 `, 1 B\.

Napoveda BIOSu: Reserved I/O (4K/8K/12K/16K/…/48K) Range for this Root Bridge\.

Tovarni hodnota: ` 4 `\.



*Type:*
null or integer between 4 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reserved-i-o-pci-express-root-port-4



**Reserved I/O** (menu PCI Express Root Port 4), ` Setup+0x197 `, 1 B\.

Napoveda BIOSu: Reserved I/O (4K/8K/12K/16K/…/48K) Range for this Root Bridge\.

Tovarni hodnota: ` 4 `\.



*Type:*
null or integer between 4 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reserved-i-o-pci-express-root-port-5



**Reserved I/O** (menu PCI Express Root Port 5), ` Setup+0x198 `, 1 B\.

Napoveda BIOSu: Reserved I/O (4K/8K/12K/16K/…/48K) Range for this Root Bridge\.

Tovarni hodnota: ` 4 `\.



*Type:*
null or integer between 4 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reserved-i-o-pci-express-root-port-6



**Reserved I/O** (menu PCI Express Root Port 6), ` Setup+0x199 `, 1 B\.

Napoveda BIOSu: Reserved I/O (4K/8K/12K/16K/…/48K) Range for this Root Bridge\.

Tovarni hodnota: ` 4 `\.



*Type:*
null or integer between 4 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reserved-i-o-pci-express-root-port-7



**Reserved I/O** (menu PCI Express Root Port 7), ` Setup+0x19A `, 1 B\.

Napoveda BIOSu: Reserved I/O (4K/8K/12K/16K/…/48K) Range for this Root Bridge\.

Tovarni hodnota: ` 8 `\.



*Type:*
null or integer between 4 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reserved-i-o-pci-express-root-port-8



**Reserved I/O** (menu PCI Express Root Port 8), ` Setup+0x19B `, 1 B\.

Napoveda BIOSu: Reserved I/O (4K/8K/12K/16K/…/48K) Range for this Root Bridge\.

Tovarni hodnota: ` 8 `\.



*Type:*
null or integer between 4 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-alignment-0x174



**Reseved Memory Alignment** (menu bez titulku), ` Setup+0x174 `, 1 B\.

Napoveda BIOSu: Reseved Memory Alignment (0 - 31 bits)

Tovarni hodnota: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-alignment-0x175



**Reseved Memory Alignment** (menu bez titulku), ` Setup+0x175 `, 1 B\.

Napoveda BIOSu: Reseved Memory Alignment (0 - 31 bits)

Tovarni hodnota: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-alignment-0x176



**Reseved Memory Alignment** (menu bez titulku), ` Setup+0x176 `, 1 B\.

Napoveda BIOSu: Reseved Memory Alignment (0 - 31 bits)

Tovarni hodnota: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-alignment-0x177



**Reseved Memory Alignment** (menu bez titulku), ` Setup+0x177 `, 1 B\.

Napoveda BIOSu: Reseved Memory Alignment (0 - 31 bits)

Tovarni hodnota: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-alignment-0x178



**Reseved Memory Alignment** (menu bez titulku), ` Setup+0x178 `, 1 B\.

Napoveda BIOSu: Reseved Memory Alignment (0 - 31 bits)

Tovarni hodnota: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-alignment-0x179



**Reseved Memory Alignment** (menu bez titulku), ` Setup+0x179 `, 1 B\.

Napoveda BIOSu: Reseved Memory Alignment (0 - 31 bits)

Tovarni hodnota: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-alignment-0x17a



**Reseved Memory Alignment** (menu bez titulku), ` Setup+0x17A `, 1 B\.

Napoveda BIOSu: Reseved Memory Alignment (0 - 31 bits)

Tovarni hodnota: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-alignment-0x17b



**Reseved Memory Alignment** (menu bez titulku), ` Setup+0x17B `, 1 B\.

Napoveda BIOSu: Reseved Memory Alignment (0 - 31 bits)

Tovarni hodnota: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-pci-express-root-port-1



**Reseved Memory** (menu PCI Express Root Port 1), ` Setup+0x164 `, 2 B\.

Napoveda BIOSu: Reserved Memory Range for this Root Bridge\.

Tovarni hodnota: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-pci-express-root-port-2



**Reseved Memory** (menu PCI Express Root Port 2), ` Setup+0x166 `, 2 B\.

Napoveda BIOSu: Reserved Memory Range for this Root Bridge\.

Tovarni hodnota: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-pci-express-root-port-3



**Reseved Memory** (menu PCI Express Root Port 3), ` Setup+0x168 `, 2 B\.

Napoveda BIOSu: Reserved Memory Range for this Root Bridge\.

Tovarni hodnota: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-pci-express-root-port-4



**Reseved Memory** (menu PCI Express Root Port 4), ` Setup+0x16A `, 2 B\.

Napoveda BIOSu: Reserved Memory Range for this Root Bridge\.

Tovarni hodnota: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-pci-express-root-port-5



**Reseved Memory** (menu PCI Express Root Port 5), ` Setup+0x16C `, 2 B\.

Napoveda BIOSu: Reserved Memory Range for this Root Bridge\.

Tovarni hodnota: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-pci-express-root-port-6



**Reseved Memory** (menu PCI Express Root Port 6), ` Setup+0x16E `, 2 B\.

Napoveda BIOSu: Reserved Memory Range for this Root Bridge\.

Tovarni hodnota: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-pci-express-root-port-7



**Reseved Memory** (menu PCI Express Root Port 7), ` Setup+0x170 `, 2 B\.

Napoveda BIOSu: Reserved Memory Range for this Root Bridge\.

Tovarni hodnota: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-pci-express-root-port-8



**Reseved Memory** (menu PCI Express Root Port 8), ` Setup+0x172 `, 2 B\.

Napoveda BIOSu: Reserved Memory Range for this Root Bridge\.

Tovarni hodnota: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.resolution-100x31-0x483



**Resolution 100x31** (menu bez titulku), ` Setup+0x483 `, 1 B\.

Napoveda BIOSu: Enables or disables extended terminal resolution

Tovarni hodnota: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.resolution-100x31-com0



**Resolution 100x31** (menu COM0), ` Setup+0x482 `, 1 B\.

Napoveda BIOSu: Enables or disables extended terminal resolution

Tovarni hodnota: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.restore-ac-power-loss



**Restore AC Power Loss** (menu PCH-IO Configuration), ` Setup+0x19E `, 1 B\.

Co dela stroj po navratu napajeni\. (manual str\. 44)

Napoveda BIOSu: Select AC power state when power is re-applied after a power failure\.

Tovarni hodnota: ` "Power Off" `\.

Hodnoty:

 - ` "Power Off" ` = 0: zustane vypnuty
 - ` "Power On" ` = 1: zapne se
 - ` "Last State" ` = 2: vrati se do stavu pred vypadkem



*Type:*
null or one of “Power Off”, “Power On”, “Last State”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.restore-pcie-registers



**Restore PCIE Registers** (menu PCI Express Settings), ` Setup+0x010 `, 1 B\.

Po probuzeni z S3 obnovi konfiguraci PCIe, kterou nenastavuje zadny ovladac\. (manual str\. 26)

Napoveda BIOSu: On non-PCI Express aware OS’s (Pre Windows Vista) some devices may not be correctly reinitialized after S3\. Enabling this restors PCI Express device configurations on S3 resume\. Warning: Enabling this may cause issues with other hardware after S3 resume\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 255: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ri-support



**RI Support** (menu Memory Configuration), ` Setup+0x340 `, 1 B\.

Napoveda BIOSu: Enable or disable Rank Interleave support\. NOTE: RI and HORI can not be enabled at the same time\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rmh1



**RMH1** (menu bez titulku), ` Setup+0x1A2 `, 1 B\.

Napoveda BIOSu: Enable or disable RMH1\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rmt-crosser-support

**RMT Crosser Support** (menu Memory Configuration), ` Setup+0x33A `, 1 B\.

Napoveda BIOSu: Enable or disable RmtCrosserEnable support\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.route-usb-2-0-pins-to-which-hc



**Route USB 2\.0 pins to which HC?** (menu USB Configuration), ` Setup+0x1BE `, 1 B\.

Napoveda BIOSu: Route USB 2\.0 pins to EHCI or XHCI\.

Tovarni hodnota: ` "Route all Pins to EHCI" `\.

Hodnoty:

 - ` "Route Per-Pin" ` = 0
 - ` "Route all Pins to EHCI" ` = 1
 - ` "Route all Pins to XHCI" ` = 2



*Type:*
null or one of “Route Per-Pin”, “Route all Pins to EHCI”, “Route all Pins to XHCI”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rtc-ram-lock



**RTC RAM Lock** (menu BIOS Security Configuration), ` Setup+0x094 `, 1 B\.

Napoveda BIOSu: Enable or disable bytes 38h-3Fh in the upper and lower 128-byte bank of RTC RAM lockdown\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rtd3-entry-timeout-when-screen-off-0x26c



**RTD3 entry timeout when screen off** (menu LPSS Configuration), ` Setup+0x26C `, 2 B\.

Napoveda BIOSu: RTD3 entry timeout when screen off

Tovarni hodnota: ` 500 `\.



*Type:*
null or integer between 0 and 10000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rtd3-entry-timeout-when-screen-off-0x284



**RTD3 entry timeout when screen off** (menu LPSS Configuration), ` Setup+0x284 `, 2 B\.

Napoveda BIOSu: RTD3 entry timeout when screen off

Tovarni hodnota: ` 500 `\.



*Type:*
null or integer between 0 and 10000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rtd3-entry-timeout-when-screen-off-0x28a



**RTD3 entry timeout when screen off** (menu LPSS Configuration), ` Setup+0x28A `, 2 B\.

Napoveda BIOSu: RTD3 entry timeout when screen off

Tovarni hodnota: ` 500 `\.



*Type:*
null or integer between 0 and 10000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rtd3-entry-timeout-when-screen-off-0x28e



**RTD3 entry timeout when screen off** (menu LPSS Configuration), ` Setup+0x28E `, 2 B\.

Napoveda BIOSu: RTD3 entry timeout when screen off

Tovarni hodnota: ` 500 `\.



*Type:*
null or integer between 0 and 10000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rtd3-entry-timeout-when-screen-off-0x292



**RTD3 entry timeout when screen off** (menu LPSS Configuration), ` Setup+0x292 `, 2 B\.

Napoveda BIOSu: RTD3 entry timeout when screen off

Tovarni hodnota: ` 500 `\.



*Type:*
null or integer between 0 and 10000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rtd3-entry-timeout-when-screen-off-0x296



**RTD3 entry timeout when screen off** (menu LPSS Configuration), ` Setup+0x296 `, 2 B\.

Napoveda BIOSu: RTD3 entry timeout when screen off

Tovarni hodnota: ` 500 `\.



*Type:*
null or integer between 0 and 10000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rtd3-entry-timeout-when-screen-on-0x26e



**RTD3 entry timeout when screen on** (menu LPSS Configuration), ` Setup+0x26E `, 2 B\.

Napoveda BIOSu: RTD3 entry timeout when screen on

Tovarni hodnota: ` 2000 `\.



*Type:*
null or integer between 0 and 10000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rtd3-entry-timeout-when-screen-on-0x286



**RTD3 entry timeout when screen on** (menu LPSS Configuration), ` Setup+0x286 `, 2 B\.

Napoveda BIOSu: RTD3 entry timeout when screen on

Tovarni hodnota: ` 2000 `\.



*Type:*
null or integer between 0 and 10000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rtd3-entry-timeout-when-screen-on-0x28c



**RTD3 entry timeout when screen on** (menu LPSS Configuration), ` Setup+0x28C `, 2 B\.

Napoveda BIOSu: RTD3 entry timeout when screen on

Tovarni hodnota: ` 2000 `\.



*Type:*
null or integer between 0 and 10000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rtd3-entry-timeout-when-screen-on-0x290



**RTD3 entry timeout when screen on** (menu LPSS Configuration), ` Setup+0x290 `, 2 B\.

Napoveda BIOSu: RTD3 entry timeout when screen on

Tovarni hodnota: ` 2000 `\.



*Type:*
null or integer between 0 and 10000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rtd3-entry-timeout-when-screen-on-0x294



**RTD3 entry timeout when screen on** (menu LPSS Configuration), ` Setup+0x294 `, 2 B\.

Napoveda BIOSu: RTD3 entry timeout when screen on

Tovarni hodnota: ` 2000 `\.



*Type:*
null or integer between 0 and 10000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rtd3-entry-timeout-when-screen-on-0x298



**RTD3 entry timeout when screen on** (menu LPSS Configuration), ` Setup+0x298 `, 2 B\.

Napoveda BIOSu: RTD3 entry timeout when screen on

Tovarni hodnota: ` 2000 `\.



*Type:*
null or integer between 0 and 10000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rtd3-support



**RTD3 Support** (menu Platform Misc Configuration), ` Setup+0x400 `, 1 B\.

Napoveda BIOSu: RTD3 SSDT table will be loaded if enabled\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.run-time-c7-allowed



**Run-time C7 Allowed** (menu NB PCIe Configuration), ` Setup+0x3AF `, 1 B\.

Napoveda BIOSu: Enable/Disable the entry to C7 state \[Run-time controll]\. Don’t enable this feature until you have all the approiate Save/Restore Controller/Endpoint state\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.s3-video-repost



**S3 Video Repost** (menu ACPI Settings), ` Setup+0x016 `, 1 B\.

Po probuzeni z S3 znovu spusti video BIOS (VBIOS)\. (manual str\. 27)

Napoveda BIOSu: Enable or Disable S3 Video Repost

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-controller-s



**SATA Controller(s)** (menu SATA Configuration), ` Setup+0x1D4 `, 1 B\.

Zapne nebo vypne radic SATA\. (manual str\. 31)

Napoveda BIOSu: Enable or disable SATA Device\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-controller-speed



**SATA Controller Speed** (menu SATA Configuration), ` Setup+0x1DA `, 1 B\.

Nejvyssi rychlost linek SATA\. (manual str\. 31)

Napoveda BIOSu: Indicates the maximum speed the SATA controller can support\.

Tovarni hodnota: ` "Default" `\.

Hodnoty:

 - ` "Default" ` = 0: nejvyssi podporovana
 - ` "Gen1" ` = 1: 1,5 Gb/s
 - ` "Gen2" ` = 2: 3 Gb/s
 - ` "Gen3" ` = 3: 6 Gb/s



*Type:*
null or one of “Default”, “Gen1”, “Gen2”, “Gen3”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-device-type-0x1f3



**SATA Device Type** (menu SATA Configuration), ` Setup+0x1F3 `, 1 B\.

Typ zarizeni na portu (rotacni disk nebo SSD)\. (manual str\. 31)

Napoveda BIOSu: Identify the SATA port is connected to Solid State Drive or Hard Disk Drive\.

Tovarni hodnota: ` "Hard Disk Drive" `\.

Hodnoty:

 - ` "Hard Disk Drive" ` = 0: rotacni disk
 - ` "Solid State Drive" ` = 1: SSD



*Type:*
null or one of “Hard Disk Drive”, “Solid State Drive”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-device-type-0x1f4



**SATA Device Type** (menu SATA Configuration), ` Setup+0x1F4 `, 1 B\.

Typ zarizeni na portu (rotacni disk nebo SSD)\. (manual str\. 31)

Napoveda BIOSu: Identify the SATA port is connected to Solid State Drive or Hard Disk Drive\.

Tovarni hodnota: ` "Hard Disk Drive" `\.

Hodnoty:

 - ` "Hard Disk Drive" ` = 0: rotacni disk
 - ` "Solid State Drive" ` = 1: SSD



*Type:*
null or one of “Hard Disk Drive”, “Solid State Drive”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-device-type-0x1f5



**SATA Device Type** (menu SATA Configuration), ` Setup+0x1F5 `, 1 B\.

Typ zarizeni na portu (rotacni disk nebo SSD)\. (manual str\. 31)

Napoveda BIOSu: Identify the SATA port is connected to Solid State Drive or Hard Disk Drive\.

Tovarni hodnota: ` "Hard Disk Drive" `\.

Hodnoty:

 - ` "Hard Disk Drive" ` = 0: rotacni disk
 - ` "Solid State Drive" ` = 1: SSD



*Type:*
null or one of “Hard Disk Drive”, “Solid State Drive”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-device-type-0x1f6



**SATA Device Type** (menu SATA Configuration), ` Setup+0x1F6 `, 1 B\.

Typ zarizeni na portu (rotacni disk nebo SSD)\. (manual str\. 31)

Napoveda BIOSu: Identify the SATA port is connected to Solid State Drive or Hard Disk Drive\.

Tovarni hodnota: ` "Hard Disk Drive" `\.

Hodnoty:

 - ` "Hard Disk Drive" ` = 0: rotacni disk
 - ` "Solid State Drive" ` = 1: SSD



*Type:*
null or one of “Hard Disk Drive”, “Solid State Drive”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-device-type-0x1f7



**SATA Device Type** (menu SATA Configuration), ` Setup+0x1F7 `, 1 B\.

Typ zarizeni na portu (rotacni disk nebo SSD)\. (manual str\. 31)

Napoveda BIOSu: Identify the SATA port is connected to Solid State Drive or Hard Disk Drive\.

Tovarni hodnota: ` "Hard Disk Drive" `\.

Hodnoty:

 - ` "Hard Disk Drive" ` = 0: rotacni disk
 - ` "Solid State Drive" ` = 1: SSD



*Type:*
null or one of “Hard Disk Drive”, “Solid State Drive”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-device-type-0x1f8



**SATA Device Type** (menu SATA Configuration), ` Setup+0x1F8 `, 1 B\.

Typ zarizeni na portu (rotacni disk nebo SSD)\. (manual str\. 31)

Napoveda BIOSu: Identify the SATA port is connected to Solid State Drive or Hard Disk Drive\.

Tovarni hodnota: ` "Hard Disk Drive" `\.

Hodnoty:

 - ` "Hard Disk Drive" ` = 0: rotacni disk
 - ` "Solid State Drive" ` = 1: SSD



*Type:*
null or one of “Hard Disk Drive”, “Solid State Drive”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-devslep-idle-timeout-config-0x203



**SATA DEVSLEP Idle Timeout Config** (menu SATA Configuration), ` Setup+0x203 `, 1 B\.

Napoveda BIOSu: Enable/Disable SATA DTIO Config

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-devslep-idle-timeout-config-0x204



**SATA DEVSLEP Idle Timeout Config** (menu SATA Configuration), ` Setup+0x204 `, 1 B\.

Napoveda BIOSu: Enable/Disable SATA DTIO Config

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-devslep-idle-timeout-config-0x205



**SATA DEVSLEP Idle Timeout Config** (menu SATA Configuration), ` Setup+0x205 `, 1 B\.

Napoveda BIOSu: Enable/Disable SATA DTIO Config

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-devslep-idle-timeout-config-0x206



**SATA DEVSLEP Idle Timeout Config** (menu SATA Configuration), ` Setup+0x206 `, 1 B\.

Napoveda BIOSu: Enable/Disable SATA DTIO Config

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-dito-multiplier-value-0x207



**SATA DITO Multiplier Value** (menu SATA Configuration), ` Setup+0x207 `, 1 B\.

Napoveda BIOSu: DITO Multiplier Value

Tovarni hodnota: ` 15 `\.



*Type:*
null or integer between 0 and 15 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-dito-multiplier-value-0x208



**SATA DITO Multiplier Value** (menu SATA Configuration), ` Setup+0x208 `, 1 B\.

Napoveda BIOSu: DITO Multiplier Value

Tovarni hodnota: ` 15 `\.



*Type:*
null or integer between 0 and 15 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-dito-multiplier-value-0x209



**SATA DITO Multiplier Value** (menu SATA Configuration), ` Setup+0x209 `, 1 B\.

Napoveda BIOSu: DITO Multiplier Value

Tovarni hodnota: ` 15 `\.



*Type:*
null or integer between 0 and 15 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-dito-multiplier-value-0x20a



**SATA DITO Multiplier Value** (menu SATA Configuration), ` Setup+0x20A `, 1 B\.

Napoveda BIOSu: DITO Multiplier Value

Tovarni hodnota: ` 15 `\.



*Type:*
null or integer between 0 and 15 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-dtio-value-0x20b



**SATA DTIO Value** (menu SATA Configuration), ` Setup+0x20B `, 2 B\.

Napoveda BIOSu: DEVSLEP Idle Timeout Value

Tovarni hodnota: ` 625 `\.



*Type:*
null or integer between 0 and 1000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-dtio-value-0x20d



**SATA DTIO Value** (menu SATA Configuration), ` Setup+0x20D `, 2 B\.

Napoveda BIOSu: DEVSLEP Idle Timeout Value

Tovarni hodnota: ` 625 `\.



*Type:*
null or integer between 0 and 1000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-dtio-value-0x20f



**SATA DTIO Value** (menu SATA Configuration), ` Setup+0x20F `, 2 B\.

Napoveda BIOSu: DEVSLEP Idle Timeout Value

Tovarni hodnota: ` 625 `\.



*Type:*
null or integer between 0 and 1000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-dtio-value-0x211



**SATA DTIO Value** (menu SATA Configuration), ` Setup+0x211 `, 2 B\.

Napoveda BIOSu: DEVSLEP Idle Timeout Value

Tovarni hodnota: ` 625 `\.



*Type:*
null or integer between 1 and 1000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-mode-selection-0x1d5



**SATA Mode Selection** (menu SATA Configuration), ` Setup+0x1D5 `, 1 B\.

Rezim radice SATA\. (manual str\. 31)

Napoveda BIOSu: Determines how SATA controller(s) operate\.

Tovarni hodnota: ` "AHCI" `\.

Hodnoty:

 - ` "IDE" ` = 0: kompatibilni rezim IDE
 - ` "AHCI" ` = 1: nativni AHCI (NCQ, hot plug), doporuceno pro Linux
 - ` "RAID" ` = 2: Intel RST RAID



*Type:*
null or one of “IDE”, “AHCI”, “RAID”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-mode-selection-0x1d6



**SATA Mode Selection** (menu SATA Configuration), ` Setup+0x1D6 `, 1 B\.

Rezim radice SATA\. (manual str\. 31)

Napoveda BIOSu: Determines how SATA controller(s) operate\.

Tovarni hodnota: ` "AHCI" `\.

Hodnoty:

 - ` "AHCI" ` = 1: nativni AHCI (NCQ, hot plug), doporuceno pro Linux
 - ` "RAID" ` = 2: Intel RST RAID



*Type:*
null or one of “AHCI”, “RAID”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-support



**SATA Support** (menu Boot), ` Setup+0x01A `, 1 B\.

Tovarni hodnota: ` "HDD Only" `\.

Hodnoty:

 - ` "Last Boot HDD Only" ` = 0
 - ` "All Sata Devices" ` = 1
 - ` "HDD Only" ` = 2



*Type:*
null or one of “Last Boot HDD Only”, “All Sata Devices”, “HDD Only”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-test-mode



**SATA Test Mode** (menu SATA Configuration), ` Setup+0x1D7 `, 1 B\.

Napoveda BIOSu: Enable or disable Test Mode\.

Tovarni hodnota: ` "Legacy ROM" `\.

Hodnoty:

 - ` "Legacy ROM" ` = 0
 - ` "UEFI Driver" ` = 1
 - ` "Both" ` = 2



*Type:*
null or one of “Legacy ROM”, “UEFI Driver”, “Both”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sb-crid



**SB CRID** (menu PCH-IO Configuration), ` Setup+0x08F `, 1 B\.

Napoveda BIOSu: Enable or disable SB Compatible Revision ID\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sdio-controller



**SDIO Controller** (menu LPSS Configuration), ` Setup+0x249 `, 1 B\.

Napoveda BIOSu: Enables/Disables the LPSS Controller

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sdvo-lfp-panel-type



**SDVO-LFP Panel Type** (menu LCD Control), ` Setup+0x2A5 `, 1 B\.

Napoveda BIOSu: Select SDVO panel used by Internal Graphics Device by selecting the appropriate setup item\.

Tovarni hodnota: ` "VBIOS Default" `\.

Hodnoty:

 - ` "VBIOS Default" ` = 0
 - ` "1024x768     SDVO-LFP" ` = 1
 - ` "1280x1024    SDVO-LFP" ` = 2
 - ` "1400x1050    SDVO-LFP" ` = 3
 - ` "1600x1200    SDVO-LFP" ` = 4



*Type:*
null or one of “VBIOS Default”, “1024x768     SDVO-LFP”, “1280x1024    SDVO-LFP”, “1400x1050    SDVO-LFP”, “1600x1200    SDVO-LFP”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sece-pci-express-root-port-1



**SECE** (menu PCI Express Root Port 1), ` Setup+0x0EC `, 1 B\.

Napoveda BIOSu: Enable or disable Root PCI Express System Error on Correctable Error\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sece-pci-express-root-port-2



**SECE** (menu PCI Express Root Port 2), ` Setup+0x0ED `, 1 B\.

Napoveda BIOSu: Enable or disable Root PCI Express System Error on Correctable Error\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sece-pci-express-root-port-3



**SECE** (menu PCI Express Root Port 3), ` Setup+0x0EE `, 1 B\.

Napoveda BIOSu: Enable or disable Root PCI Express System Error on Correctable Error\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sece-pci-express-root-port-4



**SECE** (menu PCI Express Root Port 4), ` Setup+0x0EF `, 1 B\.

Napoveda BIOSu: Enable or disable Root PCI Express System Error on Correctable Error\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sece-pci-express-root-port-5



**SECE** (menu PCI Express Root Port 5), ` Setup+0x0F0 `, 1 B\.

Napoveda BIOSu: Enable or disable Root PCI Express System Error on Correctable Error\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sece-pci-express-root-port-6



**SECE** (menu PCI Express Root Port 6), ` Setup+0x0F1 `, 1 B\.

Napoveda BIOSu: Enable or disable Root PCI Express System Error on Correctable Error\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sece-pci-express-root-port-7



**SECE** (menu PCI Express Root Port 7), ` Setup+0x0F2 `, 1 B\.

Napoveda BIOSu: Enable or disable Root PCI Express System Error on Correctable Error\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sece-pci-express-root-port-8



**SECE** (menu PCI Express Root Port 8), ` Setup+0x0F3 `, 1 B\.

Napoveda BIOSu: Enable or disable Root PCI Express System Error on Correctable Error\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.secondary-igfx-boot-display



**Secondary IGFX Boot Display** (menu LCD Control), ` Setup+0x2A3 `, 1 B\.

Druhy displej pouzity behem startu\. (manual str\. 42)

Napoveda BIOSu: Select Secondary Display Device

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: zadny
 - ` "CRT" ` = 4: VGA
 - ` "LVDS" ` = 8: LVDS panel
 - ` "EFP2" ` = 64: digitalni vystup (HDMI)



*Type:*
null or one of “Disabled”, “CRT”, “LVDS”, “EFP2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.security-device-support



**Security Device Support** (menu Trusted Computing), ` Setup+0x025 `, 1 B\.

Zapne podporu TPM v BIOSu a predani TPM do OS\. (manual str\. 28)

Napoveda BIOSu: Enables or Disables BIOS support for security device\. O\.S\. will not show Security Device\. TCG EFI protocol and INT1A interface will not be available\.

Tovarni hodnota: ` "Disable" `\.

Hodnoty:

 - ` "Disable" ` = 0: TPM se v BIOSu nepouziva
 - ` "Enable" ` = 1: TPM je aktivni



*Type:*
null or one of “Disable”, “Enable”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sefe-pci-express-root-port-1



**SEFE** (menu PCI Express Root Port 1), ` Setup+0x0DC `, 1 B\.

Napoveda BIOSu: Enable or disable Root PCI Express System Error on Fatal Error\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sefe-pci-express-root-port-2



**SEFE** (menu PCI Express Root Port 2), ` Setup+0x0DD `, 1 B\.

Napoveda BIOSu: Enable or disable Root PCI Express System Error on Fatal Error\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sefe-pci-express-root-port-3



**SEFE** (menu PCI Express Root Port 3), ` Setup+0x0DE `, 1 B\.

Napoveda BIOSu: Enable or disable Root PCI Express System Error on Fatal Error\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sefe-pci-express-root-port-4



**SEFE** (menu PCI Express Root Port 4), ` Setup+0x0DF `, 1 B\.

Napoveda BIOSu: Enable or disable Root PCI Express System Error on Fatal Error\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sefe-pci-express-root-port-5



**SEFE** (menu PCI Express Root Port 5), ` Setup+0x0E0 `, 1 B\.

Napoveda BIOSu: Enable or disable Root PCI Express System Error on Fatal Error\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sefe-pci-express-root-port-6



**SEFE** (menu PCI Express Root Port 6), ` Setup+0x0E1 `, 1 B\.

Napoveda BIOSu: Enable or disable Root PCI Express System Error on Fatal Error\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sefe-pci-express-root-port-7



**SEFE** (menu PCI Express Root Port 7), ` Setup+0x0E2 `, 1 B\.

Napoveda BIOSu: Enable or disable Root PCI Express System Error on Fatal Error\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sefe-pci-express-root-port-8



**SEFE** (menu PCI Express Root Port 8), ` Setup+0x0E3 `, 1 B\.

Napoveda BIOSu: Enable or disable Root PCI Express System Error on Fatal Error\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.selfrefresh-enable



**SelfRefresh Enable** (menu Memory Power and Thermal Throttling), ` Setup+0x38A `, 1 B\.

Napoveda BIOSu: Enable or disable(Enable =Def)\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.selfrefresh-idletimer



**SelfRefresh IdleTimer** (menu Memory Power and Thermal Throttling), ` Setup+0x38B `, 2 B\.

Napoveda BIOSu: Range \[64K-1;512] in DLCK800s, (512= Def)\.

Tovarni hodnota: ` 512 `\.



*Type:*
null or integer between 512 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.senfe-pci-express-root-port-1



**SENFE** (menu PCI Express Root Port 1), ` Setup+0x0E4 `, 1 B\.

Napoveda BIOSu: Enable or disable Root PCI Express System Error on Non-Fatal Error\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.senfe-pci-express-root-port-2



**SENFE** (menu PCI Express Root Port 2), ` Setup+0x0E5 `, 1 B\.

Napoveda BIOSu: Enable or disable Root PCI Express System Error on Non-Fatal Error\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.senfe-pci-express-root-port-3



**SENFE** (menu PCI Express Root Port 3), ` Setup+0x0E6 `, 1 B\.

Napoveda BIOSu: Enable or disable Root PCI Express System Error on Non-Fatal Error\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.senfe-pci-express-root-port-4



**SENFE** (menu PCI Express Root Port 4), ` Setup+0x0E7 `, 1 B\.

Napoveda BIOSu: Enable or disable Root PCI Express System Error on Non-Fatal Error\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.senfe-pci-express-root-port-5



**SENFE** (menu PCI Express Root Port 5), ` Setup+0x0E8 `, 1 B\.

Napoveda BIOSu: Enable or disable Root PCI Express System Error on Non-Fatal Error\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.senfe-pci-express-root-port-6



**SENFE** (menu PCI Express Root Port 6), ` Setup+0x0E9 `, 1 B\.

Napoveda BIOSu: Enable or disable Root PCI Express System Error on Non-Fatal Error\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.senfe-pci-express-root-port-7



**SENFE** (menu PCI Express Root Port 7), ` Setup+0x0EA `, 1 B\.

Napoveda BIOSu: Enable or disable Root PCI Express System Error on Non-Fatal Error\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.senfe-pci-express-root-port-8



**SENFE** (menu PCI Express Root Port 8), ` Setup+0x0EB `, 1 B\.

Napoveda BIOSu: Enable or disable Root PCI Express System Error on Non-Fatal Error\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sensor-hub



**Sensor Hub** (menu LPSS Configuration), ` Setup+0x24E `, 1 B\.

Napoveda BIOSu: Enables/Disables the Vendor Sensor

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sensor-standby



**Sensor Standby** (menu Platform Misc Configuration), ` Setup+0x428 `, 1 B\.

Napoveda BIOSu: Enable/Disable Sensor standby mode

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sensorhub



**SensorHub** (menu Platform Misc Configuration), ` Setup+0x40D `, 2 B\.

Napoveda BIOSu: Delay after applying power to SensorHub device after VR Ramp delay has elapsed\.

Tovarni hodnota: ` 68 `\.



*Type:*
null or integer between 0 and 1000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.serial-irq-mode



**Serial IRQ Mode** (menu PCH-IO Configuration), ` Setup+0x08D `, 1 B\.

Napoveda BIOSu: Configure Serial IRQ Mode\.

Tovarni hodnota: ` "Continuous" `\.

Hodnoty:

 - ` "Quiet" ` = 0
 - ` "Continuous" ` = 1



*Type:*
null or one of “Quiet”, “Continuous”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.serial-port-pnp0501-0-nv-0x000



**Serial Port** (menu Serial Port 1 Configuration), ` PNP0501_0_NV+0x000 `, 1 B\.

Zapne nebo vypne seriovy port COM1\. (manual str\. 37)

Napoveda BIOSu: Enable or Disable Serial Port (COM)

Tovarni hodnota: true\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.serial-port-pnp0501-1-nv-0x000



**Serial Port** (menu Serial Port 1 Configuration), ` PNP0501_1_NV+0x000 `, 1 B\.

Zapne nebo vypne seriovy port COM1\. (manual str\. 37)

Napoveda BIOSu: Enable or Disable Serial Port (COM)

Tovarni hodnota: true\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.serial-port-serial-port-2-configuration



**Serial Port** (menu Serial Port 2 Configuration), ` PNP0501_2_NV+0x000 `, 1 B\.

Zapne nebo vypne seriovy port COM2\. (manual str\. 37)

Napoveda BIOSu: Enable or Disable Serial Port (COM)

Tovarni hodnota: true\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.serial-port-serial-port-3-configuration



**Serial Port** (menu Serial Port 3 Configuration), ` PNP0501_3_NV+0x000 `, 1 B\.

Zapne nebo vypne seriovy port COM3\. (manual str\. 37)

Napoveda BIOSu: Enable or Disable Serial Port (COM)

Tovarni hodnota: true\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.serr-generation



**SERR\# Generation** (menu PCI Subsystem Settings), ` Setup+0x004 `, 1 B\.

Zda vazna systemova chyba na PCI vyvola signal SERR\#\. (manual str\. 25)

Napoveda BIOSu: Enables or Disables PCI Device to Generate SERR\#\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.setup-item-hidden



**Setup Item Hidden** (menu Advanced), ` Setup+0x49F `, 1 B\.

Napoveda BIOSu: Remove setup item\.

Tovarni hodnota: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.setup-prompt-timeout



**Setup Prompt Timeout** (menu Boot), ` Timeout+0x000 `, 2 B\.

Kolik sekund se ceka na klavesu pro vstup do setupu\. 65535 = cekat donekonecna\. (manual str\. 48)

Napoveda BIOSu: Number of seconds to wait for setup activation key\. 65535(0xFFFF) means indefinite waiting\.

Tovarni hodnota: ` 1 `\.



*Type:*
null or integer between 1 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.skin-device



**Skin Device** (menu DPTF Configuration), ` Setup+0x443 `, 1 B\.

Napoveda BIOSu: Enable/Disable Skin Thermal Device\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.slp-lan-low-on-dc-power



**SLP_LAN\# Low on DC Power** (menu PCH-IO Configuration), ` Setup+0x081 `, 1 B\.

Napoveda BIOSu: Enable/Disable SLP_LAN\# Low on DC Power\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.slp-s4-assertion-width



**SLP_S4 Assertion Width** (menu PCH-IO Configuration), ` Setup+0x19D `, 1 B\.

Minimalni delka signalu SLP_S4 (doba odpojeni napajeni pri prechodu do S4/S5)\. (manual str\. 44)

Napoveda BIOSu: Select a minimum assertion width of the SLP_S4\# signal

Tovarni hodnota: ` "1-2 Seconds" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "1-2 Seconds" ` = 1
 - ` "2-3 Seconds" ` = 2
 - ` "3-4 Seconds" ` = 3
 - ` "4-5 Seconds" ` = 4



*Type:*
null or one of “Disabled”, “1-2 Seconds”, “2-3 Seconds”, “3-4 Seconds”, “4-5 Seconds”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.smart-response-technology



**Smart Response Technology** (menu Software Feature Mask Configuration), ` Setup+0x21C `, 1 B\.

Napoveda BIOSu: Enable or disable Smart Response Technology\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.smart-self-test



**SMART Self Test** (menu SMART Settings), ` Setup+0x3EC `, 1 B\.

Napoveda BIOSu: Run SMART Self Test on all HDDs during POST\.

Tovarni hodnota: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.smbus-buffer-length



**SMBus Buffer Length** (menu Platform Thermal Configuration), ` Setup+0x238 `, 1 B\.

Napoveda BIOSu: SMBus Block Read message length for EC\.

Tovarni hodnota: ` "20" `\.

Hodnoty:

 - ` "1" ` = 1
 - ` "2" ` = 2
 - ` "5" ` = 5
 - ` "9" ` = 9
 - ` "10" ` = 10
 - ` "14" ` = 14
 - ` "20" ` = 20



*Type:*
null or one of “1”, “2”, “5”, “9”, “10”, “14”, “20”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.smi-lock



**SMI Lock** (menu BIOS Security Configuration), ` Setup+0x090 `, 1 B\.

Napoveda BIOSu: Enable or disable SMI lockdown\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.snoop-latency-multiplier-pci-express-root-port-1



**Snoop Latency Multiplier** (menu PCI Express Root Port 1), ` Setup+0x134 `, 1 B\.

Napoveda BIOSu: Snoop Latency Multiplier for PCH PCIE\.

Tovarni hodnota: ` "1024 ns" `\.

Hodnoty:

 - ` "1 ns" ` = 0
 - ` "32 ns" ` = 1
 - ` "1024 ns" ` = 2
 - ` "32768 ns" ` = 3
 - ` "1048576 ns" ` = 4
 - ` "33554432 ns" ` = 5



*Type:*
null or one of “1 ns”, “32 ns”, “1024 ns”, “32768 ns”, “1048576 ns”, “33554432 ns”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.snoop-latency-multiplier-pci-express-root-port-2



**Snoop Latency Multiplier** (menu PCI Express Root Port 2), ` Setup+0x135 `, 1 B\.

Napoveda BIOSu: Snoop Latency Multiplier for PCH PCIE\.

Tovarni hodnota: ` "1024 ns" `\.

Hodnoty:

 - ` "1 ns" ` = 0
 - ` "32 ns" ` = 1
 - ` "1024 ns" ` = 2
 - ` "32768 ns" ` = 3
 - ` "1048576 ns" ` = 4
 - ` "33554432 ns" ` = 5



*Type:*
null or one of “1 ns”, “32 ns”, “1024 ns”, “32768 ns”, “1048576 ns”, “33554432 ns”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.snoop-latency-multiplier-pci-express-root-port-3



**Snoop Latency Multiplier** (menu PCI Express Root Port 3), ` Setup+0x136 `, 1 B\.

Napoveda BIOSu: Snoop Latency Multiplier for PCH PCIE\.

Tovarni hodnota: ` "1024 ns" `\.

Hodnoty:

 - ` "1 ns" ` = 0
 - ` "32 ns" ` = 1
 - ` "1024 ns" ` = 2
 - ` "32768 ns" ` = 3
 - ` "1048576 ns" ` = 4
 - ` "33554432 ns" ` = 5



*Type:*
null or one of “1 ns”, “32 ns”, “1024 ns”, “32768 ns”, “1048576 ns”, “33554432 ns”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.snoop-latency-multiplier-pci-express-root-port-4



**Snoop Latency Multiplier** (menu PCI Express Root Port 4), ` Setup+0x137 `, 1 B\.

Napoveda BIOSu: Snoop Latency Multiplier for PCH PCIE\.

Tovarni hodnota: ` "1024 ns" `\.

Hodnoty:

 - ` "1 ns" ` = 0
 - ` "32 ns" ` = 1
 - ` "1024 ns" ` = 2
 - ` "32768 ns" ` = 3
 - ` "1048576 ns" ` = 4
 - ` "33554432 ns" ` = 5



*Type:*
null or one of “1 ns”, “32 ns”, “1024 ns”, “32768 ns”, “1048576 ns”, “33554432 ns”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.snoop-latency-multiplier-pci-express-root-port-5



**Snoop Latency Multiplier** (menu PCI Express Root Port 5), ` Setup+0x138 `, 1 B\.

Napoveda BIOSu: Snoop Latency Multiplier for PCH PCIE\.

Tovarni hodnota: ` "1024 ns" `\.

Hodnoty:

 - ` "1 ns" ` = 0
 - ` "32 ns" ` = 1
 - ` "1024 ns" ` = 2
 - ` "32768 ns" ` = 3
 - ` "1048576 ns" ` = 4
 - ` "33554432 ns" ` = 5



*Type:*
null or one of “1 ns”, “32 ns”, “1024 ns”, “32768 ns”, “1048576 ns”, “33554432 ns”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.snoop-latency-multiplier-pci-express-root-port-6



**Snoop Latency Multiplier** (menu PCI Express Root Port 6), ` Setup+0x139 `, 1 B\.

Napoveda BIOSu: Snoop Latency Multiplier for PCH PCIE\.

Tovarni hodnota: ` "1024 ns" `\.

Hodnoty:

 - ` "1 ns" ` = 0
 - ` "32 ns" ` = 1
 - ` "1024 ns" ` = 2
 - ` "32768 ns" ` = 3
 - ` "1048576 ns" ` = 4
 - ` "33554432 ns" ` = 5



*Type:*
null or one of “1 ns”, “32 ns”, “1024 ns”, “32768 ns”, “1048576 ns”, “33554432 ns”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.snoop-latency-multiplier-pci-express-root-port-7



**Snoop Latency Multiplier** (menu PCI Express Root Port 7), ` Setup+0x13A `, 1 B\.

Napoveda BIOSu: Snoop Latency Multiplier for PCH PCIE\.

Tovarni hodnota: ` "1024 ns" `\.

Hodnoty:

 - ` "1 ns" ` = 0
 - ` "32 ns" ` = 1
 - ` "1024 ns" ` = 2
 - ` "32768 ns" ` = 3
 - ` "1048576 ns" ` = 4
 - ` "33554432 ns" ` = 5



*Type:*
null or one of “1 ns”, “32 ns”, “1024 ns”, “32768 ns”, “1048576 ns”, “33554432 ns”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.snoop-latency-multiplier-pci-express-root-port-8



**Snoop Latency Multiplier** (menu PCI Express Root Port 8), ` Setup+0x13B `, 1 B\.

Napoveda BIOSu: Snoop Latency Multiplier for PCH PCIE\.

Tovarni hodnota: ` "1024 ns" `\.

Hodnoty:

 - ` "1 ns" ` = 0
 - ` "32 ns" ` = 1
 - ` "1024 ns" ` = 2
 - ` "32768 ns" ` = 3
 - ` "1048576 ns" ` = 4
 - ` "33554432 ns" ` = 5



*Type:*
null or one of “1 ns”, “32 ns”, “1024 ns”, “32768 ns”, “1048576 ns”, “33554432 ns”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.snoop-latency-ocerride-pci-express-root-port-1



**Snoop Latency Ocerride** (menu PCI Express Root Port 1), ` Setup+0x12C `, 1 B\.

Napoveda BIOSu: Snoop Latency Ocerride for PCH PCIE\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Manual" ` = 1
 - ` "Auto" ` = 2



*Type:*
null or one of “Disabled”, “Manual”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.snoop-latency-ocerride-pci-express-root-port-2

**Snoop Latency Ocerride** (menu PCI Express Root Port 2), ` Setup+0x12D `, 1 B\.

Napoveda BIOSu: Snoop Latency Ocerride for PCH PCIE\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Manual" ` = 1
 - ` "Auto" ` = 2



*Type:*
null or one of “Disabled”, “Manual”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.snoop-latency-ocerride-pci-express-root-port-3



**Snoop Latency Ocerride** (menu PCI Express Root Port 3), ` Setup+0x12E `, 1 B\.

Napoveda BIOSu: Snoop Latency Ocerride for PCH PCIE\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Manual" ` = 1
 - ` "Auto" ` = 2



*Type:*
null or one of “Disabled”, “Manual”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.snoop-latency-ocerride-pci-express-root-port-4



**Snoop Latency Ocerride** (menu PCI Express Root Port 4), ` Setup+0x12F `, 1 B\.

Napoveda BIOSu: Snoop Latency Ocerride for PCH PCIE\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Manual" ` = 1
 - ` "Auto" ` = 2



*Type:*
null or one of “Disabled”, “Manual”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.snoop-latency-ocerride-pci-express-root-port-5



**Snoop Latency Ocerride** (menu PCI Express Root Port 5), ` Setup+0x130 `, 1 B\.

Napoveda BIOSu: Snoop Latency Ocerride for PCH PCIE\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Manual" ` = 1
 - ` "Auto" ` = 2



*Type:*
null or one of “Disabled”, “Manual”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.snoop-latency-ocerride-pci-express-root-port-6



**Snoop Latency Ocerride** (menu PCI Express Root Port 6), ` Setup+0x131 `, 1 B\.

Napoveda BIOSu: Snoop Latency Ocerride for PCH PCIE\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Manual" ` = 1
 - ` "Auto" ` = 2



*Type:*
null or one of “Disabled”, “Manual”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.snoop-latency-ocerride-pci-express-root-port-7



**Snoop Latency Ocerride** (menu PCI Express Root Port 7), ` Setup+0x132 `, 1 B\.

Napoveda BIOSu: Snoop Latency Ocerride for PCH PCIE\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Manual" ` = 1
 - ` "Auto" ` = 2



*Type:*
null or one of “Disabled”, “Manual”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.snoop-latency-ocerride-pci-express-root-port-8



**Snoop Latency Ocerride** (menu PCI Express Root Port 8), ` Setup+0x133 `, 1 B\.

Napoveda BIOSu: Snoop Latency Ocerride for PCH PCIE\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Manual" ` = 1
 - ` "Auto" ` = 2



*Type:*
null or one of “Disabled”, “Manual”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.snoop-latency-value-pci-express-root-port-1



**Snoop Latency Value** (menu PCI Express Root Port 1), ` Setup+0x13C `, 1 B\.

Napoveda BIOSu: Snoop Latency Value for PCH PCIE\.

Tovarni hodnota: ` 60 `\.



*Type:*
null or integer between 0 and 252 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.snoop-latency-value-pci-express-root-port-2



**Snoop Latency Value** (menu PCI Express Root Port 2), ` Setup+0x13D `, 1 B\.

Napoveda BIOSu: Snoop Latency Value for PCH PCIE\.

Tovarni hodnota: ` 60 `\.



*Type:*
null or integer between 0 and 252 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.snoop-latency-value-pci-express-root-port-3



**Snoop Latency Value** (menu PCI Express Root Port 3), ` Setup+0x13E `, 1 B\.

Napoveda BIOSu: Snoop Latency Value for PCH PCIE\.

Tovarni hodnota: ` 60 `\.



*Type:*
null or integer between 0 and 252 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.snoop-latency-value-pci-express-root-port-4



**Snoop Latency Value** (menu PCI Express Root Port 4), ` Setup+0x13F `, 1 B\.

Napoveda BIOSu: Snoop Latency Value for PCH PCIE\.

Tovarni hodnota: ` 60 `\.



*Type:*
null or integer between 0 and 252 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.snoop-latency-value-pci-express-root-port-5



**Snoop Latency Value** (menu PCI Express Root Port 5), ` Setup+0x140 `, 1 B\.

Napoveda BIOSu: Snoop Latency Value for PCH PCIE\.

Tovarni hodnota: ` 60 `\.



*Type:*
null or integer between 0 and 252 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.snoop-latency-value-pci-express-root-port-6



**Snoop Latency Value** (menu PCI Express Root Port 6), ` Setup+0x141 `, 1 B\.

Napoveda BIOSu: Snoop Latency Value for PCH PCIE\.

Tovarni hodnota: ` 60 `\.



*Type:*
null or integer between 0 and 252 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.snoop-latency-value-pci-express-root-port-7



**Snoop Latency Value** (menu PCI Express Root Port 7), ` Setup+0x142 `, 1 B\.

Napoveda BIOSu: Snoop Latency Value for PCH PCIE\.

Tovarni hodnota: ` 60 `\.



*Type:*
null or integer between 0 and 252 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.snoop-latency-value-pci-express-root-port-8



**Snoop Latency Value** (menu PCI Express Root Port 8), ` Setup+0x143 `, 1 B\.

Napoveda BIOSu: Snoop Latency Value for PCH PCIE\.

Tovarni hodnota: ` 60 `\.



*Type:*
null or integer between 0 and 252 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.spi0-controller



**SPI0 Controller** (menu LPSS Configuration), ` Setup+0x245 `, 1 B\.

Napoveda BIOSu: Enables/Disables the LPSS Controller

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.spi1-controller



**SPI1 Controller** (menu LPSS Configuration), ` Setup+0x246 `, 1 B\.

Napoveda BIOSu: Enables/Disables the LPSS Controller

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.spin-up-device-0x1f9



**Spin Up Device** (menu SATA Configuration), ` Setup+0x1F9 `, 1 B\.

Napoveda BIOSu: On an edge detect from 0 to 1, the PCH starts a COMRESET initialization sequence to the device\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.spin-up-device-0x1fa



**Spin Up Device** (menu SATA Configuration), ` Setup+0x1FA `, 1 B\.

Napoveda BIOSu: On an edge detect from 0 to 1, the PCH starts a COMRESET initialization sequence to the device\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.spin-up-device-0x1fb



**Spin Up Device** (menu SATA Configuration), ` Setup+0x1FB `, 1 B\.

Napoveda BIOSu: On an edge detect from 0 to 1, the PCH starts a COMRESET initialization sequence to the device\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.spin-up-device-0x1fc



**Spin Up Device** (menu SATA Configuration), ` Setup+0x1FC `, 1 B\.

Napoveda BIOSu: On an edge detect from 0 to 1, the PCH starts a COMRESET initialization sequence to the device\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.spin-up-device-0x1fd



**Spin Up Device** (menu SATA Configuration), ` Setup+0x1FD `, 1 B\.

Napoveda BIOSu: On an edge detect from 0 to 1, the PCH starts a COMRESET initialization sequence to the device\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.spin-up-device-0x1fe



**Spin Up Device** (menu SATA Configuration), ` Setup+0x1FE `, 1 B\.

Napoveda BIOSu: On an edge detect from 0 to 1, the PCH starts a COMRESET initialization sequence to the device\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.spread-spectrum-clock-chip



**Spread Spectrum clock Chip** (menu LCD Control), ` Setup+0x2AF `, 1 B\.

Napoveda BIOSu: >>Hardware: Spread is controlled by chip; >>Software: Spread is controlled by BIOS\.

Tovarni hodnota: ` "Off" `\.

Hodnoty:

 - ` "Off" ` = 1
 - ` "Hardware" ` = 2
 - ` "Software" ` = 3



*Type:*
null or one of “Off”, “Hardware”, “Software”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.standarspeed-scl-high-0x25a



**StandarSpeed SCL High** (menu LPSS Configuration), ` Setup+0x25A `, 2 B\.

Napoveda BIOSu: StandarSpeed SCL High

Tovarni hodnota: ` 432 `\.



*Type:*
null or integer between 6 and 65525 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.standarspeed-scl-high-0x272



**StandarSpeed SCL High** (menu LPSS Configuration), ` Setup+0x272 `, 2 B\.

Napoveda BIOSu: StandarSpeed SCL High

Tovarni hodnota: ` 432 `\.



*Type:*
null or integer between 6 and 65525 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.standarspeed-scl-hold-0x25e



**StandarSpeed SCL Hold** (menu LPSS Configuration), ` Setup+0x25E `, 2 B\.

Napoveda BIOSu: StandarSpeed SCL Hold

Tovarni hodnota: ` 9 `\.



*Type:*
null or integer between 1 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.standarspeed-scl-hold-0x276



**StandarSpeed SCL Hold** (menu LPSS Configuration), ` Setup+0x276 `, 2 B\.

Napoveda BIOSu: StandarSpeed SCL Hold

Tovarni hodnota: ` 9 `\.



*Type:*
null or integer between 1 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.standarspeed-scl-low-0x25c



**StandarSpeed SCL Low** (menu LPSS Configuration), ` Setup+0x25C `, 2 B\.

Napoveda BIOSu: StandarSpeed SCL Low

Tovarni hodnota: ` 507 `\.



*Type:*
null or integer between 8 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.standarspeed-scl-low-0x274



**StandarSpeed SCL Low** (menu LPSS Configuration), ` Setup+0x274 `, 2 B\.

Napoveda BIOSu: StandarSpeed SCL Low

Tovarni hodnota: ` 507 `\.



*Type:*
null or integer between 8 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.stop-bits-0x475



**Stop Bits** (menu bez titulku), ` Setup+0x475 `, 1 B\.

Napoveda BIOSu: Stop bits indicate the end of a serial data packet\. (A start bit indicates the beginning)\. The standard setting is 1 stop bit\. Communication with slow devices may require more than 1 stop bit\.

Tovarni hodnota: ` "1" `\.

Hodnoty:

 - ` "1" ` = 1
 - ` "2" ` = 3



*Type:*
null or one of “1”, “2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.stop-bits-com0



**Stop Bits** (menu COM0), ` Setup+0x474 `, 1 B\.

Napoveda BIOSu: Stop bits indicate the end of a serial data packet\. (A start bit indicates the beginning)\. The standard setting is 1 stop bit\. Communication with slow devices may require more than 1 stop bit\.

Tovarni hodnota: ` "1" `\.

Hodnoty:

 - ` "1" ` = 1
 - ` "2" ` = 3



*Type:*
null or one of “1”, “2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.subtractive-decode



**Subtractive Decode** (menu PCI Express Configuration), ` Setup+0x09A `, 1 B\.

Subtraktivni dekodovani: port prijima i nezarazene adresy (pro mosty na starou PCI)\. (manual str\. 45)

Napoveda BIOSu: Enable or disable PCI Express Subtractive Decode\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.subtractive-decode-port



**Subtractive Decode Port\#** (menu PCI Express Configuration), ` Setup+0x09B `, 1 B\.

Napoveda BIOSu: Select PCI Express Subtractive Decode Root Port\. User to ensure port availability

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 7 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.summary-screen



**Summary Screen** (menu Info Report Configuration), ` Setup+0x3EA `, 1 B\.

Napoveda BIOSu: Summary Screen Support Enabled/Disabled

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.swing-control



**Swing Control** (menu NB PCIe Configuration), ` Setup+0x2C4 `, 1 B\.

Napoveda BIOSu: Perform PEG Swing Control, on IVB C0 and Later\.

Tovarni hodnota: ` "Full" `\.

Hodnoty:

 - ` "Half" ` = 1
 - ` "Full" ` = 2



*Type:*
null or one of “Half”, “Full”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.synaptics-touchpad



**Synaptics TouchPad** (menu LPSS Configuration), ` Setup+0x253 `, 1 B\.

Napoveda BIOSu: Enables/Disables the Synaptics TouchPad

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.system-language



**System Language** (menu Main), ` PlatformLang+0x000 `, 2 B\.

Napoveda BIOSu: Choose the system default language

Tovarni hodnota: ` 0 `\.

Hodnoty:

 - ` 0 ` () = 0
 - ` 1 ` () = 1



*Type:*
null or one of 0, 1



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.tcc-activation-offset



**TCC Activation Offset** (menu CPU Configuration), ` Setup+0x03B `, 1 B\.

Napoveda BIOSu: Offset from the factory TCC activation temperature

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 50 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.tcl



**tCL** (menu Custom Profile Control), ` Setup+0x392 `, 2 B\.

Napoveda BIOSu: Cas Latency Range 4-18\.

Tovarni hodnota: ` 4 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.tcm-active-status



**TCM Active Status:** (menu Trusted Computing), ` Setup+0x023 `, 1 B\.

Napoveda BIOSu: Provides the current Capability state of the security device

Tovarni hodnota: ` "Deactivated" `\.

Hodnoty:

 - ` "Activated" ` = 0
 - ` "Deactivated" ` = 1



*Type:*
null or one of “Activated”, “Deactivated”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.tcm-enabled-status



**TCM Enabled Status:** (menu Trusted Computing), ` Setup+0x022 `, 1 B\.

Napoveda BIOSu: Provides the current Capability state of the security device

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Enabled" ` = 0
 - ` "Disabled" ` = 1



*Type:*
null or one of “Enabled”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.tcm-owner-status



**TCM Owner Status:** (menu Trusted Computing), ` Setup+0x024 `, 1 B\.

Napoveda BIOSu: Provides current Ownership state\. ie: Owned or Unowned

Tovarni hodnota: ` "Unowned" `\.

Hodnoty:

 - ` "Unowned" ` = 0
 - ` "Owned" ` = 1



*Type:*
null or one of “Unowned”, “Owned”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.tcm-state



**TCM State** (menu Trusted Computing), ` Setup+0x020 `, 1 B\.

Napoveda BIOSu: Enable/Disable Security Device\. NOTE: Your Computer will reboot during restart in order to change State of the Device\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.tcwl-value



**tCWL value** (menu Custom Profile Control), ` Setup+0x3A8 `, 2 B\.

Napoveda BIOSu: Minimum CAS Write Latency Time (tCWLmin)\.

Tovarni hodnota: ` 5 `\.



*Type:*
null or integer between 0 and 12 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.terminal-type-0x47d



**Terminal Type** (menu bez titulku), ` Setup+0x47D `, 1 B\.

Emulace terminalu pro presmerovanou konzoli\.

Napoveda BIOSu: Emulation: ANSI: Extended ASCII char set\. VT100: ASCII char set\. VT100+: Extends VT100 to support color, function keys, etc\. VT-UTF8: Uses UTF8 encoding to map Unicode chars onto 1 or more bytes\.

Tovarni hodnota: ` "ANSI" `\.

Hodnoty:

 - ` "VT100" ` = 0
 - ` "VT100+" ` = 1
 - ` "VT-UTF8" ` = 2
 - ` "ANSI" ` = 3



*Type:*
null or one of “VT100”, “VT100+”, “VT-UTF8”, “ANSI”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.terminal-type-com0



**Terminal Type** (menu COM0), ` Setup+0x47C `, 1 B\.

Emulace terminalu pro presmerovanou konzoli\.

Napoveda BIOSu: Emulation: ANSI: Extended ASCII char set\. VT100: ASCII char set\. VT100+: Extends VT100 to support color, function keys, etc\. VT-UTF8: Uses UTF8 encoding to map Unicode chars onto 1 or more bytes\.

Tovarni hodnota: ` "ANSI" `\.

Hodnoty:

 - ` "VT100" ` = 0
 - ` "VT100+" ` = 1
 - ` "VT-UTF8" ` = 2
 - ` "ANSI" ` = 3



*Type:*
null or one of “VT100”, “VT100+”, “VT-UTF8”, “ANSI”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.terminal-type-console-redirection-settings



**Terminal Type** (menu Console Redirection Settings), ` Setup+0x48C `, 1 B\.

Emulace terminalu pro presmerovanou konzoli\.

Napoveda BIOSu: VT-UTF8 is the preferred terminal type for out-of-band management\. The next best choice is VT100+ and then VT100\. See above, in Console Redirection Settings page, for more Help with Terminal Type/Emulation\.

Tovarni hodnota: ` "VT-UTF8" `\.

Hodnoty:

 - ` "VT100" ` = 0
 - ` "VT100+" ` = 1
 - ` "VT-UTF8" ` = 2
 - ` "ANSI" ` = 3



*Type:*
null or one of “VT100”, “VT100+”, “VT-UTF8”, “ANSI”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.tfaw



**tFAW** (menu Custom Profile Control), ` Setup+0x3A6 `, 2 B\.

Napoveda BIOSu: Min Four Activate Window Delay Time 1-586\.

Tovarni hodnota: ` 10 `\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.thermal-device-b0-d4-f0



**Thermal Device (B0:D4:F0)** (menu System Agent (SA) Configuration), ` Setup+0x311 `, 1 B\.

Napoveda BIOSu: Enable or disable SA Thermal Device\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.thermal-reporting-ec-pec



**Thermal Reporting EC PEC** (menu Platform Thermal Configuration), ` Setup+0x239 `, 1 B\.

Napoveda BIOSu: Enable Packet Error Checking (PEC) for SMBus Block Read

Tovarni hodnota: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.throttler-ckemin-defeature



**Throttler CKEMin Defeature** (menu Memory Power and Thermal Throttling), ` Setup+0x38D `, 1 B\.

Napoveda BIOSu: On or Off(Off =Def)\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.throttler-ckemin-defeature-for-lpddr



**Throttler CKEMin Defeature For LPDDR** (menu Memory Power and Thermal Throttling), ` Setup+0x38F `, 1 B\.

Napoveda BIOSu: For LPDDR Only: On or Off\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.throttler-ckemin-timer



**Throttler CKEMin Timer** (menu Memory Power and Thermal Throttling), ` Setup+0x38E `, 1 B\.

Napoveda BIOSu: Range \[64K-1;512] in DLCK800s, (512= Def)\.

Tovarni hodnota: ` 48 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.throttler-ckemin-timer-for-lpddr



**Throttler CKEMin Timer For LPDDR** (menu Memory Power and Thermal Throttling), ` Setup+0x390 `, 1 B\.

Napoveda BIOSu: For LPDDR Only: Timer value for CKEMin, range\[255;0]\. Reqd min of SC_ROUND_T + BYTE_LENGTH (4)\.

Tovarni hodnota: ` 64 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.timing-margin-steps



**Timing Margin Steps** (menu NB PCIe Configuration), ` Setup+0x2CB `, 1 B\.

Napoveda BIOSu: Number of margin steps during Preset Search, \[1…255]\.

Tovarni hodnota: ` 2 `\.



*Type:*
null or integer between 1 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.timing-start-margin



**Timing Start Margin** (menu NB PCIe Configuration), ` Setup+0x2CC `, 1 B\.

Napoveda BIOSu: The starting value for the backward margin search, \[4…255]\.

Tovarni hodnota: ` 15 `\.



*Type:*
null or integer between 4 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.toggle-ec



**Toggle EC** (menu PCH-IO Configuration), ` Setup+0x07D `, 1 B\.

Napoveda BIOSu: Enable or disable Toggle EC

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.touchpad



**TouchPad** (menu Platform Misc Configuration), ` Setup+0x411 `, 2 B\.

Napoveda BIOSu: Delay after applying power to TouchPad device after VR Ramp delay has elapsed\.

Tovarni hodnota: ` 68 `\.



*Type:*
null or integer between 0 and 1000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.touchpanel



**TouchPanel** (menu Platform Misc Configuration), ` Setup+0x413 `, 2 B\.

Napoveda BIOSu: Delay after applying power to TouchPanel device after VR Ramp delay has elapsed\.

Tovarni hodnota: ` 68 `\.



*Type:*
null or integer between 0 and 1000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.tpd4



**TPD4** (menu LPSS Configuration), ` Setup+0x24F `, 1 B\.

Napoveda BIOSu: Enables/Disables the TPD4

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.tpm-active-status



**TPM Active Status:** (menu Trusted Computing), ` Setup+0x023 `, 1 B\.

Napoveda BIOSu: Provides the current Capability state of the security device

Tovarni hodnota: ` "Deactivated" `\.

Hodnoty:

 - ` "Activated" ` = 0
 - ` "Deactivated" ` = 1



*Type:*
null or one of “Activated”, “Deactivated”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.tpm-device-selection



**TPM Device Selection** (menu PCH-FW Configuration), ` Setup+0x3CB `, 1 B\.

Napoveda BIOSu: Selects TPM device: PTT or dTPM\. PTT - Enables PTT in SkuMgr dTPM 1\.2 - Disables PTT in SkuMgr Warning !  PTT/dTPM will be disabled and all data saved on it will be lost\.

Tovarni hodnota: ` "PTT" `\.

Hodnoty:

 - ` "dTPM 1.2" ` = 0
 - ` "PTT" ` = 1



*Type:*
null or one of “dTPM 1\.2”, “PTT”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.tpm-enabled-status



**TPM Enabled Status:** (menu Trusted Computing), ` Setup+0x022 `, 1 B\.

Napoveda BIOSu: Provides the current Capability state of the security device

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Enabled" ` = 0
 - ` "Disabled" ` = 1



*Type:*
null or one of “Enabled”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.tpm-owner-status



**TPM Owner Status:** (menu Trusted Computing), ` Setup+0x024 `, 1 B\.

Napoveda BIOSu: Provides current Ownership state\. ie: Owned or Unowned

Tovarni hodnota: ` "Unowned" `\.

Hodnoty:

 - ` "Unowned" ` = 0
 - ` "Owned" ` = 1



*Type:*
null or one of “Unowned”, “Owned”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.tpm-state



**TPM State** (menu Trusted Computing), ` Setup+0x020 `, 1 B\.

Napoveda BIOSu: Enable/Disable Security Device\. NOTE: Your Computer will reboot during restart in order to change State of the Device\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.tras



**tRAS** (menu Custom Profile Control), ` Setup+0x398 `, 2 B\.

Napoveda BIOSu: Ras Active Time 1-586\.

Tovarni hodnota: ` 9 `\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.trc



**tRC** (menu Custom Profile Control), ` Setup+0x3A4 `, 2 B\.

Napoveda BIOSu: Min Active to Active/Refresh Delay Time (tRCmin) 1-586\.

Tovarni hodnota: ` 15 `\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.trcd



**tRCD** (menu Custom Profile Control), ` Setup+0x394 `, 2 B\.

Napoveda BIOSu: Row to Col Delay Range 1-38\.

Tovarni hodnota: ` 3 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.trefi-value



**tREFI value** (menu Custom Profile Control), ` Setup+0x3AA `, 2 B\.

Napoveda BIOSu: Maximum tREFI Time (Average Periodic Refresh Interval)\.

Tovarni hodnota: ` 1 `\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.trfc



**tRFC** (menu Custom Profile Control), ` Setup+0x39C `, 2 B\.

Napoveda BIOSu: Min Refresh Recovery Delay Time 1-9363\.

Tovarni hodnota: ` 15 `\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.trp



**tRP** (menu Custom Profile Control), ` Setup+0x396 `, 2 B\.

Napoveda BIOSu: Ras Precharge Range 1-38\.

Tovarni hodnota: ` 3 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.trrd



**tRRD** (menu Custom Profile Control), ` Setup+0x39E `, 2 B\.

Napoveda BIOSu: Min Row Active to Row Active Delay Time 1-38\.

Tovarni hodnota: ` 4 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.trt-revision



**TRT Revision** (menu Policy Configuration), ` Setup+0x467 `, 1 B\.

Napoveda BIOSu: Select the TRT influence\.

Tovarni hodnota: ` "Priority" `\.

Hodnoty:

 - ` "Traditional" ` = 0
 - ` "Priority" ` = 1



*Type:*
null or one of “Traditional”, “Priority”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.trtp



**tRTP** (menu Custom Profile Control), ` Setup+0x3A2 `, 2 B\.

Napoveda BIOSu: Min Internal Read to Precharge Command Delay Time 1-38\.

Tovarni hodnota: ` 4 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.turbo-mode



**Turbo Mode** (menu CPU Configuration), ` Setup+0x04A `, 1 B\.

Intel Turbo Boost: kratkodobe zvyseni frekvence nad zakladni\.

Napoveda BIOSu: Turbo Mode\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.turn-off-unused-pci-pcie-clocks



**Turn off unused PCI/PCIe clocks** (menu Enabled), ` Setup+0x494 `, 1 B\.

Napoveda BIOSu: Disabled: all clocks turned on\. Enabled : clocks for empty PCI/PCIe slots will be turned off to save power\. Platform must be powered off for changes to take effect\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.tv1-standard



**TV1 Standard** (menu LCD Control), ` Setup+0x2B0 `, 1 B\.

Napoveda BIOSu: Select the ability to configure a TV Format

Tovarni hodnota: ` "VBIOS default" `\.

Hodnoty:

 - ` "VBIOS default" ` = 0
 - ` "NTSC_M" ` = 1
 - ` "PAL_B" ` = 2
 - ` "SECAM_L" ` = 3
 - ` "NTSC_M_J" ` = 17
 - ` "PAL_G" ` = 18
 - ` "NTSC_433" ` = 33
 - ` "PAL_D" ` = 34
 - ` "SECAM_B" ` = 35
 - ` "PAL_H" ` = 50
 - ` "SECAM_D" ` = 51
 - ` "PAL_I" ` = 66
 - ` "SECAM_G" ` = 67
 - ` "PAL_M" ` = 82
 - ` "SECAM_H" ` = 83
 - ` "HDTV_STD_SMPTE_295M_1080i50" ` = 87
 - ` "PAL_N" ` = 98
 - ` "SECAM_K" ` = 99
 - ` "HDTV_STD_SMPTE_240M_1080i59" ` = 100
 - ` "HDTV_STD_SMPTE_240M_1080i60" ` = 116
 - ` "HDTV_STD_CEAEIA_7702A_480i60" ` = 122
 - ` "HDTV_STD_SMPTE_295M_1080p50" ` = 215
 - ` "HDTV_STD_SMPTE_296M_720p50" ` = 216
 - ` "HDTV_STD_CEAEIA_7702A_480p60" ` = 233
 - ` "HDTV_STD_SMPTE_296M_720p60" ` = 248



*Type:*
null or one of “VBIOS default”, “NTSC_M”, “PAL_B”, “SECAM_L”, “NTSC_M_J”, “PAL_G”, “NTSC_433”, “PAL_D”, “SECAM_B”, “PAL_H”, “SECAM_D”, “PAL_I”, “SECAM_G”, “PAL_M”, “SECAM_H”, “HDTV_STD_SMPTE_295M_1080i50”, “PAL_N”, “SECAM_K”, “HDTV_STD_SMPTE_240M_1080i59”, “HDTV_STD_SMPTE_240M_1080i60”, “HDTV_STD_CEAEIA_7702A_480i60”, “HDTV_STD_SMPTE_295M_1080p50”, “HDTV_STD_SMPTE_296M_720p50”, “HDTV_STD_CEAEIA_7702A_480p60”, “HDTV_STD_SMPTE_296M_720p60”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.tv2-standard



**TV2 Standard** (menu LCD Control), ` Setup+0x2B1 `, 1 B\.

Napoveda BIOSu: Select the ability to configure a TV Minor Format

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "NTSC_M" ` = 1
 - ` "Enabled" ` = 2
 - ` "SECAM_L" ` = 3
 - ` "NTSC_M_J" ` = 17
 - ` "PAL_G" ` = 18
 - ` "NTSC_433" ` = 33
 - ` "PAL_D" ` = 34
 - ` "SECAM_B" ` = 35
 - ` "PAL_H" ` = 50
 - ` "SECAM_D" ` = 51
 - ` "PAL_I" ` = 66
 - ` "SECAM_G" ` = 67
 - ` "PAL_M" ` = 82
 - ` "SECAM_H" ` = 83
 - ` "HDTV_STD_SMPTE_295M_1080i50" ` = 87
 - ` "PAL_N" ` = 98
 - ` "SECAM_K" ` = 99
 - ` "HDTV_STD_SMPTE_240M_1080i59" ` = 100
 - ` "HDTV_STD_SMPTE_240M_1080i60" ` = 116
 - ` "HDTV_STD_CEAEIA_7702A_480i60" ` = 122
 - ` "HDTV_STD_SMPTE_295M_1080p50" ` = 215
 - ` "HDTV_STD_SMPTE_296M_720p50" ` = 216
 - ` "HDTV_STD_CEAEIA_7702A_480p60" ` = 233
 - ` "HDTV_STD_SMPTE_296M_720p60" ` = 248



*Type:*
null or one of “Disabled”, “NTSC_M”, “Enabled”, “SECAM_L”, “NTSC_M_J”, “PAL_G”, “NTSC_433”, “PAL_D”, “SECAM_B”, “PAL_H”, “SECAM_D”, “PAL_I”, “SECAM_G”, “PAL_M”, “SECAM_H”, “HDTV_STD_SMPTE_295M_1080i50”, “PAL_N”, “SECAM_K”, “HDTV_STD_SMPTE_240M_1080i59”, “HDTV_STD_SMPTE_240M_1080i60”, “HDTV_STD_CEAEIA_7702A_480i60”, “HDTV_STD_SMPTE_295M_1080p50”, “HDTV_STD_SMPTE_296M_720p50”, “HDTV_STD_CEAEIA_7702A_480p60”, “HDTV_STD_SMPTE_296M_720p60”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.twr



**tWR** (menu Custom Profile Control), ` Setup+0x39A `, 2 B\.

Napoveda BIOSu: Min Write Recovery Time Range 1-38\.

Tovarni hodnota: ` 5 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.twtr



**tWTR** (menu Custom Profile Control), ` Setup+0x3A0 `, 2 B\.

Napoveda BIOSu: Min Internal Write to Read Command Delay Time 1-38\.

Tovarni hodnota: ` 3 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.uart0-controller



**UART0 Controller** (menu LPSS Configuration), ` Setup+0x247 `, 1 B\.

Napoveda BIOSu: Enables/Disables the LPSS Controller

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.uart1-controller



**UART1 Controller** (menu LPSS Configuration), ` Setup+0x248 `, 1 B\.

Napoveda BIOSu: Enables/Disables the LPSS Controller

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.uefi-boot



**UEFI Boot** (menu Boot), ` Setup+0x492 `, 1 B\.

Povoli start z UEFI zavadecu\.

Napoveda BIOSu: This option Enables/Disables boot from the UEFI Devices\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.unpopulated-links



**Unpopulated Links** (menu PCI Express Settings), ` Setup+0x00F `, 1 B\.

Co s porty bez pripojeneho zarizeni\. (manual str\. 26)

Napoveda BIOSu: In order to save power, software will disable unpopulated PCI Express links, if this option set to ‘Disable Link’\.

Tovarni hodnota: ` "Keep Link ON" `\.

Hodnoty:

 - ` "Keep Link ON" ` = 0: nechat linku napajenou
 - ` "Disabled" ` = 1: vypnout kvuli uspore



*Type:*
null or one of “Keep Link ON”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.urr-pci-express-root-port-1



**URR** (menu PCI Express Root Port 1), ` Setup+0x0AC `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Unsupported Request Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.urr-pci-express-root-port-2



**URR** (menu PCI Express Root Port 2), ` Setup+0x0AD `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Unsupported Request Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.urr-pci-express-root-port-3



**URR** (menu PCI Express Root Port 3), ` Setup+0x0AE `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Unsupported Request Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.urr-pci-express-root-port-4



**URR** (menu PCI Express Root Port 4), ` Setup+0x0AF `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Unsupported Request Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.urr-pci-express-root-port-5



**URR** (menu PCI Express Root Port 5), ` Setup+0x0B0 `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Unsupported Request Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.urr-pci-express-root-port-6



**URR** (menu PCI Express Root Port 6), ` Setup+0x0B1 `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Unsupported Request Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.urr-pci-express-root-port-7



**URR** (menu PCI Express Root Port 7), ` Setup+0x0B2 `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Unsupported Request Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.urr-pci-express-root-port-8



**URR** (menu PCI Express Root Port 8), ` Setup+0x0B3 `, 1 B\.

Napoveda BIOSu: Enable or disable PCI Express Unsupported Request Reporting\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-2-0-controller-mode



**USB 2\.0 Controller Mode** (menu bez titulku), ` UsbSupport+0x01E `, 1 B\.

Napoveda BIOSu: Configures the USB 2\.0 controller in HiSpeed (480Mbps) or FullSpeed (12Mbps)\.

Tovarni hodnota: ` "HiSpeed" `\.

Hodnoty:

 - ` "FullSpeed" ` = 0
 - ` "HiSpeed" ` = 1



*Type:*
null or one of “FullSpeed”, “HiSpeed”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-2-0-pin-0



**USB 2\.0 PIN \#0** (menu USB Configuration), ` Setup+0x1BF `, 1 B\.

Tovarni hodnota: ` "Route to EHCI" `\.

Hodnoty:

 - ` "Route to EHCI" ` = 0
 - ` "Route to XHCI" ` = 1



*Type:*
null or one of “Route to EHCI”, “Route to XHCI”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-2-0-pin-1



**USB 2\.0 PIN \#1** (menu USB Configuration), ` Setup+0x1C0 `, 1 B\.

Tovarni hodnota: ` "Route to EHCI" `\.

Hodnoty:

 - ` "Route to EHCI" ` = 0
 - ` "Route to XHCI" ` = 1



*Type:*
null or one of “Route to EHCI”, “Route to XHCI”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-2-0-pin-10



**USB 2\.0 PIN \#10** (menu USB Configuration), ` Setup+0x1C9 `, 1 B\.

Tovarni hodnota: ` "Route to EHCI" `\.

Hodnoty:

 - ` "Route to EHCI" ` = 0
 - ` "Route to XHCI" ` = 1



*Type:*
null or one of “Route to EHCI”, “Route to XHCI”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-2-0-pin-11



**USB 2\.0 PIN \#11** (menu USB Configuration), ` Setup+0x1CA `, 1 B\.

Tovarni hodnota: ` "Route to EHCI" `\.

Hodnoty:

 - ` "Route to EHCI" ` = 0
 - ` "Route to XHCI" ` = 1



*Type:*
null or one of “Route to EHCI”, “Route to XHCI”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-2-0-pin-12



**USB 2\.0 PIN \#12** (menu USB Configuration), ` Setup+0x1CB `, 1 B\.

Tovarni hodnota: ` "Route to EHCI" `\.

Hodnoty:

 - ` "Route to EHCI" ` = 0
 - ` "Route to XHCI" ` = 1



*Type:*
null or one of “Route to EHCI”, “Route to XHCI”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-2-0-pin-13



**USB 2\.0 PIN \#13** (menu USB Configuration), ` Setup+0x1CC `, 1 B\.

Tovarni hodnota: ` "Route to EHCI" `\.

Hodnoty:

 - ` "Route to EHCI" ` = 0
 - ` "Route to XHCI" ` = 1



*Type:*
null or one of “Route to EHCI”, “Route to XHCI”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-2-0-pin-2

**USB 2\.0 PIN \#2** (menu USB Configuration), ` Setup+0x1C1 `, 1 B\.

Tovarni hodnota: ` "Route to EHCI" `\.

Hodnoty:

 - ` "Route to EHCI" ` = 0
 - ` "Route to XHCI" ` = 1



*Type:*
null or one of “Route to EHCI”, “Route to XHCI”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-2-0-pin-3



**USB 2\.0 PIN \#3** (menu USB Configuration), ` Setup+0x1C2 `, 1 B\.

Tovarni hodnota: ` "Route to EHCI" `\.

Hodnoty:

 - ` "Route to EHCI" ` = 0
 - ` "Route to XHCI" ` = 1



*Type:*
null or one of “Route to EHCI”, “Route to XHCI”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-2-0-pin-4



**USB 2\.0 PIN \#4** (menu USB Configuration), ` Setup+0x1C3 `, 1 B\.

Tovarni hodnota: ` "Route to EHCI" `\.

Hodnoty:

 - ` "Route to EHCI" ` = 0
 - ` "Route to XHCI" ` = 1



*Type:*
null or one of “Route to EHCI”, “Route to XHCI”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-2-0-pin-5



**USB 2\.0 PIN \#5** (menu USB Configuration), ` Setup+0x1C4 `, 1 B\.

Tovarni hodnota: ` "Route to EHCI" `\.

Hodnoty:

 - ` "Route to EHCI" ` = 0
 - ` "Route to XHCI" ` = 1



*Type:*
null or one of “Route to EHCI”, “Route to XHCI”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-2-0-pin-6



**USB 2\.0 PIN \#6** (menu USB Configuration), ` Setup+0x1C5 `, 1 B\.

Tovarni hodnota: ` "Route to EHCI" `\.

Hodnoty:

 - ` "Route to EHCI" ` = 0
 - ` "Route to XHCI" ` = 1



*Type:*
null or one of “Route to EHCI”, “Route to XHCI”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-2-0-pin-7



**USB 2\.0 PIN \#7** (menu USB Configuration), ` Setup+0x1C6 `, 1 B\.

Tovarni hodnota: ` "Route to EHCI" `\.

Hodnoty:

 - ` "Route to EHCI" ` = 0
 - ` "Route to XHCI" ` = 1



*Type:*
null or one of “Route to EHCI”, “Route to XHCI”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-2-0-pin-8



**USB 2\.0 PIN \#8** (menu USB Configuration), ` Setup+0x1C7 `, 1 B\.

Tovarni hodnota: ` "Route to EHCI" `\.

Hodnoty:

 - ` "Route to EHCI" ` = 0
 - ` "Route to XHCI" ` = 1



*Type:*
null or one of “Route to EHCI”, “Route to XHCI”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-2-0-pin-9



**USB 2\.0 PIN \#9** (menu USB Configuration), ` Setup+0x1C8 `, 1 B\.

Tovarni hodnota: ` "Route to EHCI" `\.

Hodnoty:

 - ` "Route to EHCI" ` = 0
 - ` "Route to XHCI" ` = 1



*Type:*
null or one of “Route to EHCI”, “Route to XHCI”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-3-0-pin-1



**USB 3\.0 PIN \#1** (menu USB Configuration), ` Setup+0x1CE `, 1 B\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-3-0-pin-2



**USB 3\.0 PIN \#2** (menu USB Configuration), ` Setup+0x1CF `, 1 B\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-3-0-pin-3



**USB 3\.0 PIN \#3** (menu USB Configuration), ` Setup+0x1D0 `, 1 B\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-3-0-pin-4



**USB 3\.0 PIN \#4** (menu USB Configuration), ` Setup+0x1D1 `, 1 B\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-3-0-pin-5



**USB 3\.0 PIN \#5** (menu USB Configuration), ` Setup+0x1D2 `, 1 B\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-3-0-pin-6



**USB 3\.0 PIN \#6** (menu USB Configuration), ` Setup+0x1D3 `, 1 B\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-camera



**USB Camera** (menu Platform Misc Configuration), ` Setup+0x41C `, 1 B\.

Napoveda BIOSu: USB Camera option is applicable only for WhiteTipmountain1 and Sawtoothpeak with USB Camera Feature rework\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-configure



**USB Configure** (menu AMT Configuration), ` Setup+0x3DD `, 1 B\.

Zda lze AMT nakonfigurovat z USB klice\. (manual str\. 33)

Napoveda BIOSu: Enable/Disable USB Configure function\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-mass-storage-driver-support



**USB Mass Storage Driver Support** (menu USB Configuration), ` UsbSupport+0x01F `, 1 B\.

Ovladac USB disku v BIOSu\.

Napoveda BIOSu: Enable/Disable USB Mass Storage Driver Support\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-port-0



**USB Port \#0** (menu USB Configuration), ` Setup+0x1A7 `, 1 B\.

Napoveda BIOSu: Disable USB port\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-port-1-platform-misc-configuration



**USB Port 1** (menu Platform Misc Configuration), ` Setup+0x418 `, 1 B\.

Napoveda BIOSu: USB RTD3 support\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "High Speed" ` = 1
 - ` "Super Speed" ` = 2



*Type:*
null or one of “Disabled”, “High Speed”, “Super Speed”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-port-1-usb-configuration



**USB Port \#1** (menu USB Configuration), ` Setup+0x1A8 `, 1 B\.

Napoveda BIOSu: Disable USB port\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-port-10



**USB Port \#10** (menu USB Configuration), ` Setup+0x1B1 `, 1 B\.

Napoveda BIOSu: Disable USB port\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-port-11



**USB Port \#11** (menu USB Configuration), ` Setup+0x1B2 `, 1 B\.

Napoveda BIOSu: Disable USB port\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-port-12



**USB Port \#12** (menu USB Configuration), ` Setup+0x1B3 `, 1 B\.

Napoveda BIOSu: Disable USB port\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-port-13



**USB Port \#13** (menu USB Configuration), ` Setup+0x1B4 `, 1 B\.

Napoveda BIOSu: Disable USB port\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-port-2-platform-misc-configuration



**USB Port 2** (menu Platform Misc Configuration), ` Setup+0x419 `, 1 B\.

Napoveda BIOSu: USB RTD3 support\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "High Speed" ` = 1
 - ` "Super Speed" ` = 2



*Type:*
null or one of “Disabled”, “High Speed”, “Super Speed”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-port-2-usb-configuration



**USB Port \#2** (menu USB Configuration), ` Setup+0x1A9 `, 1 B\.

Napoveda BIOSu: Disable USB port\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-port-3



**USB Port \#3** (menu USB Configuration), ` Setup+0x1AA `, 1 B\.

Napoveda BIOSu: Disable USB port\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-port-4



**USB Port \#4** (menu USB Configuration), ` Setup+0x1AB `, 1 B\.

Napoveda BIOSu: Disable USB port\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-port-5



**USB Port \#5** (menu USB Configuration), ` Setup+0x1AC `, 1 B\.

Napoveda BIOSu: Disable USB port\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-port-6



**USB Port \#6** (menu USB Configuration), ` Setup+0x1AD `, 1 B\.

Napoveda BIOSu: Disable USB port\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-port-7



**USB Port \#7** (menu USB Configuration), ` Setup+0x1AE `, 1 B\.

Napoveda BIOSu: Disable USB port\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-port-8



**USB Port \#8** (menu USB Configuration), ` Setup+0x1AF `, 1 B\.

Napoveda BIOSu: Disable USB port\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-port-9



**USB Port \#9** (menu USB Configuration), ` Setup+0x1B0 `, 1 B\.

Napoveda BIOSu: Disable USB port\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-ports-per-port-disable-control



**USB Ports Per-Port Disable Control** (menu USB Configuration), ` Setup+0x1A5 `, 1 B\.

Povoli vypinani jednotlivych portu USB 0-13 zvlast\. (manual str\. 46)

Napoveda BIOSu: Control each of the USB ports (0~13) disabling\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-precondition



**USB Precondition** (menu USB Configuration), ` Setup+0x1A0 `, 1 B\.

Pripravi radic a porty USB predem pro rychlejsi vyctu zarizeni\. (manual str\. 46)

Napoveda BIOSu: Precondition work on USB host controller and root ports for faster enumeration\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-support-boot



**USB Support** (menu Boot), ` Setup+0x01C `, 1 B\.

Napoveda BIOSu: If Disabled, all USB devices will NOT be available until after OS boot\. If Partial Initial, USB Mass Storage and specific USB port/device will NOT be available before OS boot\. If Enabled, all USB devices will be available in OS and Post\.

Tovarni hodnota: ` "Partial Initial" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Full Initial" ` = 1
 - ` "Partial Initial" ` = 2



*Type:*
null or one of “Disabled”, “Full Initial”, “Partial Initial”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-support-usb-configuration



**USB Support** (menu USB Configuration), ` UsbSupport+0x000 `, 1 B\.

Napoveda BIOSu: USB Support Parameters

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-transfer-time-out



**USB transfer time-out** (menu USB Configuration), ` UsbSupport+0x009 `, 1 B\.

Limit pro prenosy control, bulk a interrupt\. (manual str\. 35)

Napoveda BIOSu: The time-out value for Control, Bulk, and Interrupt transfers\.

Tovarni hodnota: ` "20 sec" `\.

Hodnoty:

 - ` "1 sec" ` = 1
 - ` "5 sec" ` = 5
 - ` "10 sec" ` = 10
 - ` "20 sec" ` = 20



*Type:*
null or one of “1 sec”, “5 sec”, “10 sec”, “20 sec”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-wake-from-s4-support



**USB Wake From S4 Support** (menu PCH-IO Configuration), ` Setup+0x2A1 `, 1 B\.

USB smi probudit stroj z hibernace S4\. (manual str\. 44)

Napoveda BIOSu: Enable or disable USB to wake the system from S4\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb3-0-support



**USB3\.0 Support** (menu USB Configuration), ` UsbSupport+0x01A `, 1 B\.

Podpora USB 3\.0 (xHCI) v BIOSu\. (manual str\. 35)

Napoveda BIOSu: Enable/Disable USB3\.0 (XHCI) Controller support\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb30-port-0



**USB30 Port \#0** (menu USB Configuration), ` Setup+0x1B5 `, 1 B\.

Napoveda BIOSu: Disable USB30 port\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb30-port-1



**USB30 Port \#1** (menu USB Configuration), ` Setup+0x1B6 `, 1 B\.

Napoveda BIOSu: Disable USB30 port\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb30-port-2



**USB30 Port \#2** (menu USB Configuration), ` Setup+0x1B7 `, 1 B\.

Napoveda BIOSu: Disable USB30 port\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb30-port-3



**USB30 Port \#3** (menu USB Configuration), ` Setup+0x1B8 `, 1 B\.

Napoveda BIOSu: Disable USB30 port\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb30-port-4



**USB30 Port \#4** (menu USB Configuration), ` Setup+0x1B9 `, 1 B\.

Napoveda BIOSu: Disable USB30 port\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb30-port-5



**USB30 Port \#5** (menu USB Configuration), ` Setup+0x1BA `, 1 B\.

Napoveda BIOSu: Disable USB30 port\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.use-watchdog-timer-for-icc



**Use Watchdog Timer for ICC** (menu Enabled), ` Setup+0x493 `, 1 B\.

Napoveda BIOSu: Enable Watchdog Timer operation for ICC\. If enabled, Watchdog Timer will be started after ICC-related changes\. This timer detects platform instability caused by wrong clock settings\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.user-power-weights-enable



**User Power Weights Enable** (menu Dram Power Meter), ` Setup+0x357 `, 1 B\.

Napoveda BIOSu: Enable: User provided power weights, scalue factor, and channel power floor values are used\. Disable: BIOS sets power weights, scalue factor, and channel power floor values based on DIMMs present in system\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.vga-palette-snoop



**VGA Palette Snoop** (menu PCI Subsystem Settings), ` Setup+0x002 `, 1 B\.

Zda maji dalsi karty sledovat zapisy do palety VGA (jen pro stare zachytne karty)\. (manual str\. 25)

Napoveda BIOSu: Enables or Disables VGA Palette Registers Snooping\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.vga-support



**VGA Support** (menu Boot), ` Setup+0x01B `, 1 B\.

Napoveda BIOSu: If Auto, only install Legacy OpRom with Legacy OS and logo would NOT be shown during post\. Efi driver will still be installed with EFI OS\.

Tovarni hodnota: ` "EFI Driver" `\.

Hodnoty:

 - ` "Auto" ` = 0
 - ` "EFI Driver" ` = 1



*Type:*
null or one of “Auto”, “EFI Driver”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.virtual-temperature-sensor-vts



**Virtual Temperature Sensor (VTS)** (menu Memory Thermal Configuration), ` Setup+0x34A `, 1 B\.

Napoveda BIOSu: Enable or disable Virtual Temperature Sensor (VTS)\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.voltage-margin-steps



**Voltage Margin Steps** (menu NB PCIe Configuration), ` Setup+0x2CD `, 1 B\.

Napoveda BIOSu: Number of margin steps \[1…255] during Preset Search\.

Tovarni hodnota: ` 2 `\.



*Type:*
null or integer between 1 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.voltage-start-margin



**Voltage Start Margin** (menu NB PCIe Configuration), ` Setup+0x2CE `, 1 B\.

Napoveda BIOSu: The starting value \[4…255] for the backward margin search\.

Tovarni hodnota: ` 20 `\.



*Type:*
null or integer between 4 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.vr-current-value



**VR Current value** (menu CPU Configuration), ` Setup+0x042 `, 2 B\.

Napoveda BIOSu: Voltage Regulator Current Limit\.0 means AUTO\.

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 8191 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.vr-current-value-lock



**VR Current value lock** (menu CPU Configuration), ` Setup+0x041 `, 1 B\.

Napoveda BIOSu: Locks VR Current value from further writes until a reset\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.vr-device



**VR Device** (menu DPTF Configuration), ` Setup+0x44D `, 1 B\.

Napoveda BIOSu: Enable/Disabl VR Thermal Device\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.vr-ramp-up-delay



**VR Ramp up delay** (menu Platform Misc Configuration), ` Setup+0x403 `, 2 B\.

Napoveda BIOSu: Delay between subsequent VR ramp ups if they are all Turn ON at the same time

Tovarni hodnota: ` 16 `\.



*Type:*
null or integer between 0 and 100 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.vr-staggering-delay



**VR Staggering delay** (menu Platform Misc Configuration), ` Setup+0x401 `, 2 B\.

Napoveda BIOSu: Delay between subsequent VR power on to avoid current spike

Tovarni hodnota: ` 10 `\.



*Type:*
null or integer between 0 and 100 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.vt-d



**VT-d** (menu System Agent (SA) Configuration), ` Setup+0x313 `, 1 B\.

Intel VT-d (IOMMU) pro predavani zarizeni virtualnim strojum a DMA ochranu\. (manual str\. 40)

Napoveda BIOSu: Check to enable VT-d function on MCH\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.vt-utf8-combo-key-support-0x47f



**VT-UTF8 Combo Key Support** (menu bez titulku), ` Setup+0x47F `, 1 B\.

Napoveda BIOSu: Enable VT-UTF8 Combination Key Support for ANSI/VT100 terminals

Tovarni hodnota: true\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.vt-utf8-combo-key-support-com0



**VT-UTF8 Combo Key Support** (menu COM0), ` Setup+0x47E `, 1 B\.

Napoveda BIOSu: Enable VT-UTF8 Combination Key Support for ANSI/VT100 terminals

Tovarni hodnota: true\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.wa-gpio



**WA GPIO** (menu Platform Misc Configuration), ` Setup+0x41E `, 1 B\.

Napoveda BIOSu: Steal RTD3 GPIO 77 from SDHC device and use for a PCIE slot\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "SLOT 1" ` = 1
 - ` "SLOT 6" ` = 6



*Type:*
null or one of “Disabled”, “SLOT 1”, “SLOT 6”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.wake-on-lan



**Wake on LAN** (menu PCH-IO Configuration), ` Setup+0x080 `, 1 B\.

Probuzeni pres LAN1 ze spanku\. (manual str\. 44)

Napoveda BIOSu: Enable or disable integrated LAN to wake the system\. (The Wake On LAN cannot be disabled if ME is on at Sx state\.)

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.wake-system-with-dynamic-time



**Wake system with Dynamic Time** (menu S5 RTC Wake Settings), ` Setup+0x02D `, 1 B\.

Probuzeni z S5 po uplynuti zadaneho poctu minut od vypnuti\.

Napoveda BIOSu: Enable or disable System wake on alarm event\. When enabled, System will wake on the current time + Increase minute(s)

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.wake-system-with-fixed-time



**Wake system with Fixed Time** (menu S5 RTC Wake Settings), ` Setup+0x02C `, 1 B\.

Probuzeni z vypnuteho stavu (S5) hodinami RTC v pevne zadany cas (den/hodina/minuta/sekunda)\. (manual str\. 29)

Napoveda BIOSu: Enable or disable System wake on alarm event\. When enabled, System will wake on the hr::min::sec specified

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.wake-up-day



**Wake up Day** (menu S5 RTC Wake Settings), ` Setup+0x02E `, 1 B\.

Napoveda BIOSu: Select 0 for daily system wake up 1-31 for which day of the month that you would like the system to wake up

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.wake-up-hour



**Wake up hour** (menu S5 RTC Wake Settings), ` Setup+0x02F `, 1 B\.

Napoveda BIOSu: select 0-23 For example enter 3 for 3am and 15 for 3pm

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 23 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.wake-up-minute



**Wake up minute** (menu S5 RTC Wake Settings), ` Setup+0x030 `, 1 B\.

Napoveda BIOSu: 0 - 59

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 59 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.wake-up-minute-increase



**Wake up minute increase** (menu S5 RTC Wake Settings), ` Setup+0x032 `, 1 B\.

Napoveda BIOSu: 1 - 5

Tovarni hodnota: ` 1 `\.



*Type:*
null or integer between 1 and 5 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.wake-up-second



**Wake up second** (menu S5 RTC Wake Settings), ` Setup+0x031 `, 1 B\.

Napoveda BIOSu: 0 - 59

Tovarni hodnota: ` 0 `\.



*Type:*
null or integer between 0 and 59 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.warm-budget-ch0-dimm0



**Warm Budget Ch0 Dimm0** (menu Memory Thermal Reporting), ` Setup+0x36E `, 1 B\.

Napoveda BIOSu: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Tovarni hodnota: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.warm-budget-ch0-dimm1



**Warm Budget Ch0 Dimm1** (menu Memory Thermal Reporting), ` Setup+0x36F `, 1 B\.

Napoveda BIOSu: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Tovarni hodnota: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.warm-budget-ch1-dimm0



**Warm Budget Ch1 Dimm0** (menu Memory Thermal Reporting), ` Setup+0x370 `, 1 B\.

Napoveda BIOSu: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Tovarni hodnota: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.warm-budget-ch1-dimm1



**Warm Budget Ch1 Dimm1** (menu Memory Thermal Reporting), ` Setup+0x371 `, 1 B\.

Napoveda BIOSu: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Tovarni hodnota: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.warm-threshold-ch0-dimm0-0x366



**Warm Threshold Ch0 Dimm0** (menu Memory Thermal Reporting), ` Setup+0x366 `, 1 B\.

Napoveda BIOSu: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Tovarni hodnota: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.warm-threshold-ch0-dimm0-0x367



**Warm Threshold Ch0 Dimm0** (menu Memory Thermal Reporting), ` Setup+0x367 `, 1 B\.

Napoveda BIOSu: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Tovarni hodnota: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.warm-threshold-ch1-dimm0-0x368



**Warm Threshold Ch1 Dimm0** (menu Memory Thermal Reporting), ` Setup+0x368 `, 1 B\.

Napoveda BIOSu: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Tovarni hodnota: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.warm-threshold-ch1-dimm0-0x369



**Warm Threshold Ch1 Dimm0** (menu Memory Thermal Reporting), ` Setup+0x369 `, 1 B\.

Napoveda BIOSu: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Tovarni hodnota: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.watchdog



**WatchDog** (menu AMT Configuration), ` Setup+0x3E1 `, 1 B\.

Watchdog AMT, ktery hlida start BIOSu a OS\. (manual str\. 34)

Napoveda BIOSu: Enable/Disable WatchDog Timer\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.write-energy-ch0dimm0



**Write Energy Ch0Dimm0** (menu Dram Power Meter), ` Setup+0x37F `, 1 B\.

Napoveda BIOSu: Write Energy Contribution, range\[255;0]\.

Tovarni hodnota: ` 221 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.write-energy-ch0dimm1



**Write Energy Ch0Dimm1** (menu Dram Power Meter), ` Setup+0x37E `, 1 B\.

Napoveda BIOSu: Write Energy Contribution, range\[255;0]\.

Tovarni hodnota: ` 221 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.write-energy-ch1dimm0



**Write Energy Ch1Dimm0** (menu Dram Power Meter), ` Setup+0x389 `, 1 B\.

Napoveda BIOSu: Write Energy Contribution, range\[255;0]\.

Tovarni hodnota: ` 221 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.write-energy-ch1dimm1



**Write Energy Ch1Dimm1** (menu Dram Power Meter), ` Setup+0x388 `, 1 B\.

Napoveda BIOSu: Write Energy Contribution, range\[255;0]\.

Tovarni hodnota: ` 221 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.xhci-hand-off



**XHCI Hand-off** (menu USB Configuration), ` UsbSupport+0x01B `, 1 B\.

BIOS preda radic xHCI OS i bez jeho zadosti (obezlicka pro OS bez podpory)\. (manual str\. 35)

Napoveda BIOSu: This is a workaround for OSes without XHCI hand-off support\. The XHCI ownership change should be claimed by XHCI driver\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0: vypnuto
 - ` "Enabled" ` = 1: zapnuto



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.xhci-mode



**XHCI Mode** (menu USB Configuration), ` Setup+0x1A1 `, 1 B\.

Rezim radice USB 3\.0 (xHCI) a smerovani portu mezi EHCI a xHCI\. (manual str\. 46)

Napoveda BIOSu: Mode of operation of xHCI controller\.

Tovarni hodnota: ` "Auto" `\.

Hodnoty:

 - ` "Disabled" ` = 0: jen EHCI, USB 3\.0 nefunguje
 - ` "Enabled" ` = 1: vse pres xHCI od startu
 - ` "Auto" ` = 2: BIOS prepne porty na xHCI, kdyz o to OS pozada
 - ` "Smart Auto" ` = 3: dle predchoziho stavu OS
 - ` "Manual" ` = 4: rucni smerovani pinu



*Type:*
null or one of “Disabled”, “Enabled”, “Auto”, “Smart Auto”, “Manual”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.xhci-pre-boot-driver



**XHCI Pre-Boot Driver** (menu USB Configuration), ` Setup+0x1BB `, 1 B\.

Napoveda BIOSu: Enable or disable XHCI Pre-Boot Driver support\.

Tovarni hodnota: ` "Enabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.zpodd



**ZPODD** (menu Platform Misc Configuration), ` Setup+0x41B `, 1 B\.

Napoveda BIOSu: Zero Power ODD option is applicable only for WhiteTipmountain1 with ZPODD Feature rework\.

Tovarni hodnota: ` "Disabled" `\.

Hodnoty:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.version



Verze firmwaru (adresar v bios/versions)\. Offsety voleb plati jen pro ni;
` ark-bios ` na jinem firmwaru nic nezapise\.



*Type:*
value “mio5271-v110” (singular enum)



*Default:*

```nix
"mio5271-v110"
```


