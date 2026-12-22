## ark1550\.bios\.enable



Whether to enable ark-bios and /etc/ark-bios/settings (backup and setting of the ARK-1550 BIOS)\.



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



## ark1550\.bios\.applyOnBoot

Run ` ark-bios apply -y ` once at boot and print the result to the system
console (` console=ttyS0 ` → COM1)\. Only on boards reporting SMBIOS board_name
SHARKBAY (MIO-5271); ` ark-bios ` itself still refuses unknown firmware\.
Meant for the ISO: boot the stick, read “ARK-BIOS: OK” on the serial console\.



*Type:*
boolean



*Default:*

```nix
false
```



## ark1550\.bios\.clearPassword



Remove the administrator and user password (variable AMITSESetup)\.



*Type:*
boolean



*Default:*

```nix
false
```



## ark1550\.bios\.lines



Resulting writes for biosset\.py (` Setup+0x19E=1 `, ` Password=clear `)\.



*Type:*
list of string *(read only)*



*Default:*

```nix
[ ]
```



## ark1550\.bios\.settings



BIOS setup options\. The key is the slug of the prompt, on collision extended
by the menu, or by the offset\. ` null ` = leave the value in the BIOS unchanged\.



*Type:*
submodule



*Default:*

```nix
{ }
```



## ark1550\.bios\.settings\.enable-acpi-auto-configuration



**Enable ACPI Auto Configuration** (menu ACPI Settings), ` Setup+0x011 `, 1 B\.

The BIOS builds the ACPI setup itself; when on, the manual ACPI options are ignored\. (manual p\. 27)

BIOS help: Enables or Disables BIOS ACPI Auto Configuration\.

Factory value: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.enable-hibernation



**Enable Hibernation** (menu ACPI Settings), ` Setup+0x015 `, 1 B\.

Whether the OS may use hibernation (S4)\. May not work with some OSes\. (manual p\. 27)

BIOS help: Enables or Disables System ability to Hibernate (OS/S4 Sleep State)\. This option may be not effective with some OS\.

Factory value: true\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.enable-nb-crid



**Enable NB CRID** (menu System Agent (SA) Configuration), ` Setup+0x314 `, 1 B\.

BIOS help: Enable or disable NB CRID WorkAround\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: To enable or disable the PEG\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Enable or disable xHCI SuperSpeed support\.

Factory value: ` "Disable all Pins" `\.

Values:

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

BIOS help: Enable Package C state demotion\.

Factory value: ` "Disabled" `\.

Values:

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

Deepest allowed power-saving state of the whole CPU package\.

BIOS help: Package C State limit

Factory value: ` "AUTO" `\.

Values:

 - ` "C0/C1" ` = 0
 - ` "C2" ` = 1
 - ` "C3" ` = 2
 - ` "C6" ` = 3
 - ` "C7" ` = 4
 - ` "C7s" ` = 5
 - ` "AUTO" ` = 255: per CPU



*Type:*
null or one of “C0/C1”, “C2”, “C3”, “C6”, “C7”, “C7s”, “AUTO”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.package-c-state-undemotion



**Package C state undemotion** (menu CPU Configuration), ` Setup+0x05E `, 1 B\.

BIOS help: Enable Package C state undemotion

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: When enabled, PACKAGE_POWER_LIMIT MSR will be locked and a reset will be required to unlock the register\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: This limit is for 1 core active\. 0 means using the factory-configured value\.

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\."10sec-power-button-ovr"



**10Sec Power Button OVR** (menu Platform Misc Configuration), ` Setup+0x423 `, 1 B\.

BIOS help: Enable/Disable 10Sec Power Button Override feature\. When enabled, Power button must be pressed for 10 seconds to cause an unconditional S5 transition(Power Button Override)\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: This limit is for 2 cores active\. 0 means using the factory-configured value\.

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\."3-core-ratio-limit"



**3-Core Ratio Limit** (menu CPU Configuration), ` Setup+0x03F `, 1 B\.

BIOS help: This limit is for 3 cores active\.  0 means using the factory-configured value\.

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\."4-core-ratio-limit"



**4-Core Ratio Limit** (menu CPU Configuration), ` Setup+0x040 `, 1 B\.

BIOS help: This limit is for 4 cores active\.  0 means using the factory-configured value\.

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ac-brick-capacity



**AC Brick Capacity** (menu PCH-IO Configuration), ` Setup+0x23B `, 1 B\.

BIOS help: Specify the AC Brick capacity

Factory value: ` "90W AC Brick" `\.

Values:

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

BIOS help: Enable/Disable Active Policy\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable ACPI 5\.0 platform generation of SCI on CPPC command completion\. When Enabled, Platform generates GPE/SCI\. When Disabled\. Platform does not generate GPE/SCI and OS polls for command completion\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable ACPI 5\.0 Collaborative Control (CPPC) support\. When Enabled, Platform exposes CPPC interfaces to Operating System\. When Disabled, Platform exposes legacy (non-CPPC) proessor interfaces to Operating System\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable/Disable ACPI CTDP BIOS supoort

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Open a memory buffer for storing debug strings\.Use method ADBG to write strings to buffer\.

Factory value: ` "Disabled" `\.

Values:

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

Reports to the OS support for the low-power S0 idle state (connected standby)\. (manual p\. 27)

BIOS help: Enable or Disable ACPI Low Power S0 Idle Support\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.acpi-sleep-state



**ACPI Sleep State** (menu ACPI Settings), ` Setup+0x012 `, 2 B\.

Which sleep state the BIOS offers the OS when it asks for suspend\. (manual p\. 27)

BIOS help: Select ACPI sleep state the system will enter when the SUSPEND button is pressed\.

Factory value: ` "S3 only(Suspend to RAM)" `\.

Values:

 - ` "Suspend Disabled" ` = 0: sleep not allowed
 - ` "S1 only(CPU Stop Clock)" ` = 1: S1 only, CPU clock stops
 - ` "S3 only(Suspend to RAM)" ` = 2: S3 only, suspend to RAM
 - ` "Both S1 and S3 available for OS to choose from" ` = 3: the OS picks S1 or S3



*Type:*
null or one of “Suspend Disabled”, “S1 only(CPU Stop Clock)”, “S3 only(Suspend to RAM)”, “Both S1 and S3 available for OS to choose from”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.acpi-t-state



**ACPI T State** (menu CPU Configuration), ` Setup+0x057 `, 1 B\.

BIOS help: Enable/Disable ACPI T state support

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Activate Energy Contribution, range\[255;0]\.

Factory value: ` 172 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.activate-energy-ch0dimm1



**Activate Energy Ch0Dimm1** (menu Dram Power Meter), ` Setup+0x37A `, 1 B\.

BIOS help: Activate Energy Contribution, range\[255;0]\.

Factory value: ` 172 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.activate-energy-ch1dimm0



**Activate Energy Ch1Dimm0** (menu Dram Power Meter), ` Setup+0x385 `, 1 B\.

BIOS help: Activate Energy Contribution, range\[255;0]\.

Factory value: ` 172 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.activate-energy-ch1dimm1



**Activate Energy Ch1Dimm1** (menu Dram Power Meter), ` Setup+0x384 `, 1 B\.

BIOS help: Activate Energy Contribution, range\[255;0]\.

Factory value: ` 172 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.activate-remote-assistance-process



**Activate Remote Assistance Process** (menu AMT Configuration), ` Setup+0x3DB `, 1 B\.

Starts CIRA, i\.e\. AMT connecting to the administrator’s remote console\. (manual p\. 33)

BIOS help: Trigger CIRA boot\.

Factory value: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.active-memory-threshold



**Active Memory Threshold** (menu Intel® Rapid Start Technology), ` Setup+0x3BB `, 4 B\.

BIOS help: Try to support RST when partition size > Active Page Threshold size in MB\. When setting to zero, it will be in AUTO mode and check if partition size is enough at S3 entry\.

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.active-page-threshold-support



**Active Page Threshold Support** (menu Intel® Rapid Start Technology), ` Setup+0x3BA `, 1 B\.

BIOS help: Support RST with small partition\.

Factory value: ` "Disabled" `\.

Values:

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

Number of active CPU cores\. (manual p\. 30)

BIOS help: Number of cores to enable in each processor package\.

Factory value: ` "All" `\.

Values:

 - ` "All" ` = 0: all cores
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

BIOS help: This value controls the temperature of the ACPI Active Thermal Trip Point\.

Factory value: ` "71 C" `\.

Values:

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

BIOS help: This value controls the temperature of the ACPI Active Thermal Trip Point\.

Factory value: ` "71 C" `\.

Values:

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

BIOS help: This value controls the temperature of the ACPI Active Thermal Trip Point\.

Factory value: ` "63 C" `\.

Values:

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

BIOS help: This value controls the temperature of the ACPI Active Thermal Trip Point\.

Factory value: ` "63 C" `\.

Values:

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

BIOS help: This value controls the temperature of the ACPI Active Thermal Trip Point\.

Factory value: ` "63 C" `\.

Values:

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

BIOS help: This value controls the temperature of the ACPI Active Thermal Trip Point\.

Factory value: ` "63 C" `\.

Values:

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

BIOS help: This value controls the temperature of the ACPI Active Thermal Trip Point\.

Factory value: ` "63 C" `\.

Values:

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

BIOS help: This value controls the temperature of the ACPI Active Trip Point 0 - the point in which the OS will turn the processor fan on Active Trip Point 0 Fan Speed\.

Factory value: ` "71 C" `\.

Values:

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

BIOS help: Active Trip Point 0 Fan Speed in percentage\. Value must be betwen 0 (Fan off) - 100 (Max fan speed)\. This is the speed at which fan will run when Active Trip Point 0 is crossed\.

Factory value: ` 100 `\.



*Type:*
null or integer between 0 and 100 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.active-trip-point-1



**Active Trip Point 1** (menu Platform Thermal Configuration), ` Setup+0x220 `, 1 B\.

BIOS help: This value controls the temperature of the ACPI Active Trip Point 1 - the point in which the OS will turn the processor fan on Active Trip Point 1 Fan Speed\.

Factory value: ` "55 C" `\.

Values:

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

BIOS help: Active Trip Point 1 Fan Speed in percentage\. Value must be betwen 0 (Fan off) - 100 (Max fan speed)\. This value must be less than Active Trip Point 0 Fan speed\. This is the speed at which fan will run when Active Trip 1 is crossed\.

Factory value: ` 75 `\.



*Type:*
null or integer between 0 and 100 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.adapter-input-current



**Adapter Input current** (menu PCH-IO Configuration), ` Setup+0x240 `, 2 B\.

BIOS help: Max adapter input current in milli Amps\.

Factory value: ` 4740 `\.



*Type:*
null or integer between 1 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.adjacent-cache-line-prefetch



**Adjacent Cache Line Prefetch** (menu CPU Configuration), ` Setup+0x046 `, 1 B\.

Along with the requested cache line, the neighbouring one is prefetched too\. (manual p\. 30)

BIOS help: Enable the Mid Level Cache (L2) prefetching of adjacent cache lines\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.adsp-delay



**ADSP Delay** (menu Platform Misc Configuration), ` Setup+0x409 `, 2 B\.

BIOS help: Delay after applying power to ADSP device\.

Factory value: ` 200 `\.



*Type:*
null or integer between 0 and 1000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.aggressive-lpm-support



**Aggressive LPM Support** (menu SATA Configuration), ` Setup+0x1D9 `, 1 B\.

The SATA controller may put links into a power-saving state (ALPM)\. (manual p\. 31)

BIOS help: Enable PCH to aggressively enter link power state\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.alert-enable-lock



**Alert Enable Lock** (menu without title), ` Setup+0x22E `, 1 B\.

BIOS help: Lock all Alert Enable settings

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable or disable GPIO-based resets to PEG endpoint(s) during margin search, if needed

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enables/Disables the Alps Touchpad

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Report alternate Device ID

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Always re-search Gen3 Preset, even it has been done once\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable/Disable Ambient Thermal Device\.

Factory value: ` "Enabled" `\.

Values:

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

Wait time before asking AMT for boot options (ASF_GET_BOOT_OPTIONS)\. (manual p\. 33)

BIOS help: Set timer to wait before sending ASF_GET_BOOT_OPTIONS\.

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.aperture-size



**Aperture Size** (menu Graphics Configuration), ` Setup+0x2B8 `, 1 B\.

Size of the graphics window in the address space\. (manual p\. 41)

BIOS help: Select the Aperture Size

Factory value: ` "256MB" `\.

Values:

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

Support for the ASF standard for reporting events to remote management\. (manual p\. 33)

BIOS help: Enable/Disable Alert Specification Format\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.aspm-l0s-0x2bc



**ASPM L0s** (menu NB PCIe Configuration), ` Setup+0x2BC `, 1 B\.

BIOS help: Enable PCIe ASPM L0s\.

Factory value: ` "Both Root and Endpoint Ports" `\.

Values:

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

BIOS help: Enable PCIe ASPM L0s\.

Factory value: ` "Both Root and Endpoint Ports" `\.

Values:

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

BIOS help: Enable PCIe ASPM L0s\.

Factory value: ` "Both Root and Endpoint Ports" `\.

Values:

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

Link power saving on PCIe root port 1\. (manual p\. 45)

BIOS help: Set the ASPM Level: Force L0s - Force all links to L0s State : AUTO - BIOS auto configure : DISABLE - Disables ASPM

Factory value: ` "Auto" `\.

Values:

 - ` "Disabled" ` = 0: no power saving
 - ` "L0s" ` = 1: L0s only
 - ` "L1" ` = 2: L1 only
 - ` "L0sL1" ` = 3: L0s and L1
 - ` "Auto" ` = 4: per device



*Type:*
null or one of “Disabled”, “L0s”, “L1”, “L0sL1”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.aspm-support-pci-express-root-port-2



**ASPM Support** (menu PCI Express Root Port 2), ` Setup+0x0A5 `, 1 B\.

Link power saving on PCIe root port 2\. (manual p\. 45)

BIOS help: Set the ASPM Level: Force L0s - Force all links to L0s State : AUTO - BIOS auto configure : DISABLE - Disables ASPM

Factory value: ` "Auto" `\.

Values:

 - ` "Disabled" ` = 0: no power saving
 - ` "L0s" ` = 1: L0s only
 - ` "L1" ` = 2: L1 only
 - ` "L0sL1" ` = 3: L0s and L1
 - ` "Auto" ` = 4: per device



*Type:*
null or one of “Disabled”, “L0s”, “L1”, “L0sL1”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.aspm-support-pci-express-root-port-3



**ASPM Support** (menu PCI Express Root Port 3), ` Setup+0x0A6 `, 1 B\.

Link power saving on PCIe root port 3\. (manual p\. 45)

BIOS help: Set the ASPM Level: Force L0s - Force all links to L0s State : AUTO - BIOS auto configure : DISABLE - Disables ASPM

Factory value: ` "Auto" `\.

Values:

 - ` "Disabled" ` = 0: no power saving
 - ` "L0s" ` = 1: L0s only
 - ` "L1" ` = 2: L1 only
 - ` "L0sL1" ` = 3: L0s and L1
 - ` "Auto" ` = 4: per device



*Type:*
null or one of “Disabled”, “L0s”, “L1”, “L0sL1”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.aspm-support-pci-express-root-port-4



**ASPM Support** (menu PCI Express Root Port 4), ` Setup+0x0A7 `, 1 B\.

Link power saving on PCIe root port 4\. (manual p\. 45)

BIOS help: Set the ASPM Level: Force L0s - Force all links to L0s State : AUTO - BIOS auto configure : DISABLE - Disables ASPM

Factory value: ` "Auto" `\.

Values:

 - ` "Disabled" ` = 0: no power saving
 - ` "L0s" ` = 1: L0s only
 - ` "L1" ` = 2: L1 only
 - ` "L0sL1" ` = 3: L0s and L1
 - ` "Auto" ` = 4: per device



*Type:*
null or one of “Disabled”, “L0s”, “L1”, “L0sL1”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.aspm-support-pci-express-root-port-5



**ASPM Support** (menu PCI Express Root Port 5), ` Setup+0x0A8 `, 1 B\.

Link power saving on PCIe root port 5\. (manual p\. 45)

BIOS help: Set the ASPM Level: Force L0s - Force all links to L0s State : AUTO - BIOS auto configure : DISABLE - Disables ASPM

Factory value: ` "Auto" `\.

Values:

 - ` "Disabled" ` = 0: no power saving
 - ` "L0s" ` = 1: L0s only
 - ` "L1" ` = 2: L1 only
 - ` "L0sL1" ` = 3: L0s and L1
 - ` "Auto" ` = 4: per device



*Type:*
null or one of “Disabled”, “L0s”, “L1”, “L0sL1”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.aspm-support-pci-express-root-port-6



**ASPM Support** (menu PCI Express Root Port 6), ` Setup+0x0A9 `, 1 B\.

Link power saving on PCIe root port 6\. (manual p\. 45)

BIOS help: Set the ASPM Level: Force L0s - Force all links to L0s State : AUTO - BIOS auto configure : DISABLE - Disables ASPM

Factory value: ` "Auto" `\.

Values:

 - ` "Disabled" ` = 0: no power saving
 - ` "L0s" ` = 1: L0s only
 - ` "L1" ` = 2: L1 only
 - ` "L0sL1" ` = 3: L0s and L1
 - ` "Auto" ` = 4: per device



*Type:*
null or one of “Disabled”, “L0s”, “L1”, “L0sL1”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.aspm-support-pci-express-root-port-7



**ASPM Support** (menu PCI Express Root Port 7), ` Setup+0x0AA `, 1 B\.

Link power saving on PCIe root port 7\. (manual p\. 45)

BIOS help: Set the ASPM Level: Force L0s - Force all links to L0s State : AUTO - BIOS auto configure : DISABLE - Disables ASPM

Factory value: ` "Auto" `\.

Values:

 - ` "Disabled" ` = 0: no power saving
 - ` "L0s" ` = 1: L0s only
 - ` "L1" ` = 2: L1 only
 - ` "L0sL1" ` = 3: L0s and L1
 - ` "Auto" ` = 4: per device



*Type:*
null or one of “Disabled”, “L0s”, “L1”, “L0sL1”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.aspm-support-pci-express-root-port-8



**ASPM Support** (menu PCI Express Root Port 8), ` Setup+0x0AB `, 1 B\.

Link power saving on PCIe root port 8\. (manual p\. 45)

BIOS help: Set the ASPM Level: Force L0s - Force all links to L0s State : AUTO - BIOS auto configure : DISABLE - Disables ASPM

Factory value: ` "Auto" `\.

Values:

 - ` "Disabled" ` = 0: no power saving
 - ` "L0s" ` = 1: L0s only
 - ` "L1" ` = 2: L1 only
 - ` "L0sL1" ` = 3: L0s and L1
 - ` "Auto" ` = 4: per device



*Type:*
null or one of “Disabled”, “L0s”, “L1”, “L0sL1”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.aspm-support-pci-express-settings



**ASPM Support** (menu PCI Express Settings), ` Setup+0x00A `, 1 B\.

Power saving of the PCIe link (Active State Power Management) for devices behind the ports\. (manual p\. 26)

BIOS help: Set the ASPM Level: Force L0s - Force all links to L0s State : AUTO - BIOS auto configure : DISABLE - Disables ASPM

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: no power saving
 - ` "Force L0s" ` = 1: force the L0s state
 - ` "Auto" ` = 55: per link capabilities



*Type:*
null or one of “Disabled”, “Force L0s”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.atmel-touchpanel



**Atmel TouchPanel** (menu LPSS Configuration), ` Setup+0x250 `, 1 B\.

BIOS help: Enables/Disables the Atmel TouchPanel

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.audio-delay



**Audio Delay** (menu without title), ` Setup+0x407 `, 2 B\.

BIOS help: Delay after applying power to HD Audio(Realtek) codec device\.

Factory value: ` 200 `\.



*Type:*
null or integer between 0 and 1000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.audio-dsp



**Audio DSP** (menu Audio DSP Configuration), ` Setup+0x29A `, 1 B\.

BIOS help: Control of the Audio DSP device\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Select codec configuration\.

Factory value: ` "Realtek" `\.

Values:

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

BIOS help: Audio DSP D3 Power Gating in D3\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Audio DSP device will be exposed as ACPI or PCI device\.

Factory value: ` "ACPI Mode" `\.

Values:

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

Automatic switching of the transmitter direction for RS-485 on COM2\.

BIOS help: Enable or Disable Auto Flow control

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.auto-flow-control-serial-port-3-configuration



**Auto Flow Control** (menu Serial Port 3 Configuration), ` Setup+0x3F6 `, 1 B\.

Automatic switching of the transmitter direction for RS-485 on COM3\.

BIOS help: Enable or Disable Auto Flow control

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.automatic-thermal-reporting



**Automatic Thermal Reporting** (menu Platform Thermal Configuration), ` Setup+0x21F `, 1 B\.

BIOS help: Configure _CRT, _PSV and _AC0 automatically based on values recommended in BWG’s Thermal Reporting for Thermal Management settings\. Set to Disabled for manual configuration\.

Factory value: true\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.azalia-docking-support



**Azalia Docking Support** (menu PCH Azalia Configuration), ` Setup+0x08A `, 1 B\.

Docking station support for HD Audio\. (manual p\. 47)

BIOS help: Enable or disable Azalia Docking Support of Audio Controller\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.azalia-pme



**Azalia PME** (menu PCH Azalia Configuration), ` Setup+0x08B `, 1 B\.

The HD Audio controller may wake the system (PME)\. (manual p\. 47)

BIOS help: Enable or disable Power Management capability of Audio Controller\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.backlight-control



**Backlight Control** (menu LCD Control), ` Setup+0x2AD `, 1 B\.

BIOS help: Back Light Control Setting

Factory value: ` "PWM Normal" `\.

Values:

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

How the panel backlight is controlled\. (manual p\. 36)

BIOS help: Switch Backlight Enable Polarity for PWM or DC mode

Factory value: ` "DC mode" `\.

Values:

 - ` "PWM" ` = 0: pulse-width modulation
 - ` "DC mode" ` = 1: DC voltage



*Type:*
null or one of “PWM”, “DC mode”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.bdat-acpi-table-support



**BDAT ACPI Table Support** (menu System Agent (SA) Configuration), ` Setup+0x315 `, 1 B\.

BIOS help: Enables support for the BDAT ACPI table\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: >>Auto: GMCH Use VBT Default;             >>Level n: Enabled with Selected Aggressiveness Level\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Enable or disable BIOS Interface lockdown\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable or disable BIOS lock enable (BLE) bit\.

Factory value: ` "Disabled" `\.

Values:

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

AMT watchdog limit for the BIOS run\. (manual p\. 34)

BIOS help: Set BIOS watchdog timer\.

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.bist-enable



**BIST Enable** (menu AMI Graphic Output Protocol Policy), ` Setup+0x49E `, 1 B\.

BIOS help: Starts or stops the BIST on the integrated display panel\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.bits-per-second-0x46f



**Bits per second** (menu without title), ` Setup+0x46F `, 1 B\.

Speed of the console serial port\.

BIOS help: Selects serial port transmission speed\. The speed must be matched on the other side\. Long or noisy lines may require lower speeds\.

Factory value: ` "115200" `\.

Values:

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

Speed of the console serial port\.

BIOS help: Selects serial port transmission speed\. The speed must be matched on the other side\. Long or noisy lines may require lower speeds\.

Factory value: ` "115200" `\.

Values:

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

Speed of the console serial port\.

BIOS help: Selects serial port transmission speed\. The speed must be matched on the other side\. Long or noisy lines may require lower speeds\.

Factory value: ` "115200" `\.

Values:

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

BIOS help: Enables/Disables the Bluetooth Support

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Board Capability - SUS_PWR_DN_ACK -> Send Disabled to PCH, DeepSx -> Show DeepSx Policies

Factory value: ` "SUS_PWR_DN_ACK" `\.

Values:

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

BIOS help: Sets the system boot order

Factory value: ` 0 `\.

Values:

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

BIOS help: Sets the system boot order

Factory value: ` 0 `\.

Values:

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

Which device types can be booted from\.

BIOS help: This option controls what devices system can boot to

Factory value: ` "Legacy only" `\.

Values:

 - ` "UEFI and Legacy" ` = 0: both
 - ` "Legacy only" ` = 1: legacy only
 - ` "UEFI only" ` = 2: UEFI only



*Type:*
null or one of “UEFI and Legacy”, “Legacy only”, “UEFI only”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.boot-performance-mode



**Boot performance mode** (menu CPU Configuration), ` Setup+0x048 `, 1 B\.

BIOS help: Select the performance state that the BIOS will set before OS handoff\.

Factory value: ` "Turbo Performance" `\.

Values:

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

NumLock state after power-on\. (manual p\. 48)

BIOS help: Select the keyboard NumLock state

Factory value: ` "Off" `\.

Values:

 - ` "Off" ` = 0: off
 - ` "On" ` = 1: on



*Type:*
null or one of “Off”, “On”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.brightnesst-setting



**Brightnesst Setting** (menu AMI Graphic Output Protocol Policy), ` Setup+0x49A `, 4 B\.

BIOS help: Set Gop Brightnesst value

Factory value: ` 255 `\.



*Type:*
null or integer between 0 and 4294967295 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.btcg



**BTCG** (menu USB Configuration), ` Setup+0x1BD `, 1 B\.

Trunk clock gating of the USB controller to save power\. (manual p\. 46)

BIOS help: Enabling/disabling trunk clock gating\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.c-state-pre-wake



**C state Pre-Wake** (menu CPU Configuration), ` Setup+0x061 `, 1 B\.

BIOS help: Enable or disable C state Pre-Wake feature

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Processor will conditionally demote C3/C6/C7 requests to C1 based on uncore auto-demote information

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Un-demotion from Demoted C1\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Processor will conditionally demote C6/C7 requests to C3 based on uncore auto-demote information

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Un-demotion from Demoted C1\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Configure Short/Long latency for C6

Factory value: ` "Short" `\.

Values:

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

BIOS help: Configure Short/Long latency for C7

Factory value: ` "Long" `\.

Values:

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

BIOS help: Enable or disable PCI Express Device Correctable Error Reporting\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Device Correctable Error Reporting\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Device Correctable Error Reporting\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Device Correctable Error Reporting\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Device Correctable Error Reporting\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Device Correctable Error Reporting\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Device Correctable Error Reporting\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Device Correctable Error Reporting\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Configure MSR 0xE2\[15], CFG lock bit\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Select the BIT to be used for Channel Interleaved mode\. NOTE: BIT7 will interlave the channels at a 2 cacheline granularity, BIT8 at 4 and BIT9 at 8\.

Factory value: ` "BIT07" `\.

Values:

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

BIOS help: Set the BIT(s) to be included in the XOR function\. NOTE: BIT mask corresponds to BITS\[19:6]

Factory value: ` 12494 `\.



*Type:*
null or integer between 1 and 16383 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ch-hash-support



**Ch Hash Support** (menu Memory Configuration), ` Setup+0x34B `, 1 B\.

BIOS help: Enable or disable Channel Hash Support\. NOTE: ONLY if Memory interleaved Mode\.

Factory value: ` "Enabled" `\.

Values:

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

IO address and interrupt of port COM1\. (manual p\. 37)

BIOS help: Select an optimal setting for Super IO device\.

Factory value: ` "Auto" `\.

Values:

 - ` "Auto" ` = 0: the BIOS chooses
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

IO address and interrupt of port COM1\. (manual p\. 37)

BIOS help: Select an optimal setting for Super IO device\.

Factory value: ` "Auto" `\.

Values:

 - ` "Auto" ` = 0: the BIOS chooses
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

IO address and interrupt of port COM2\. (manual p\. 37)

BIOS help: Select an optimal setting for Super IO device\.

Factory value: ` "Auto" `\.

Values:

 - ` "Auto" ` = 0: the BIOS chooses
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

IO address and interrupt of port COM3\. (manual p\. 37)

BIOS help: Select an optimal setting for Super IO device\.

Factory value: ` "Auto" `\.

Values:

 - ` "Auto" ` = 0: the BIOS chooses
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

BIOS help: Enable or disable dimms on channel A\.

Factory value: ` "Disable DIMM1" `\.

Values:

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

BIOS help: Enable or disable dimms on Channel B\.

Factory value: ` "Disable Both DIMMS" `\.

Values:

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

BIOS help: Enable or disable SA CHAP Device\.

Factory value: ` "Disabled" `\.

Values:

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

Electrical interface of port COM2\.

BIOS help: Change the Serial Port Mode\.

Factory value: ` "RS-232 Mode" `\.

Values:

 - ` "RS-232 Mode" ` = 0: RS-232
 - ` "RS-422 Mode" ` = 1: RS-422 (four-wire)
 - ` "RS-485 Mode" ` = 2: RS-485 (two-wire, half duplex)



*Type:*
null or one of “RS-232 Mode”, “RS-422 Mode”, “RS-485 Mode”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.choose-serial-port-mode-serial-port-3-configuration



**Choose Serial Port Mode** (menu Serial Port 3 Configuration), ` Setup+0x3F8 `, 1 B\.

Electrical interface of port COM3\.

BIOS help: Change the Serial Port Mode\.

Factory value: ` "RS-232 Mode" `\.

Values:

 - ` "RS-232 Mode" ` = 0: RS-232
 - ` "RS-422 Mode" ` = 1: RS-422 (four-wire)
 - ` "RS-485 Mode" ` = 2: RS-485 (two-wire, half duplex)



*Type:*
null or one of “RS-232 Mode”, “RS-422 Mode”, “RS-485 Mode”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.clkrun-logic



**CLKRUN\# Logic** (menu PCH-IO Configuration), ` Setup+0x08C `, 1 B\.

BIOS help: Enable the CLKRUN\# logic to stop the PCI clocks\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable: CLTM pcode algorithm will be used\. Note: CLTM will preceed OLTM\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Current Low Power Mode Setting\.

Factory value: ` "Disable LPM" `\.

Values:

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

BIOS help: Instructs the policy to use Active Cores if they are available\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Instructs the policy whether to use Core offlining or SMT offlining if Active core control is enabled to be used in P1 or when performance control is applied\.

Factory value: ` "Core Off lining" `\.

Values:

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

BIOS help: Instructs the policy whether to use Core offlining or SMT offlining if Active core control is enabled to be used in P0 or when power control is applied\.

Factory value: ` "SMT Off lining" `\.

Values:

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

BIOS help: Instructs the policy when to initiate Active Core control if enabled\. Note: 16=LFM\.

Factory value: ` 16 `\.



*Type:*
null or integer between 0 and 16 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.clpo-step-size



**CLPO Step size** (menu DPTF Configuration), ` Setup+0x458 `, 1 B\.

BIOS help: Instructs the policy to take away logical processores in the specified percentage steps\.

Factory value: ` 50 `\.



*Type:*
null or integer between 0 and 100 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.config-tdp



**Config TDP** (menu DPTF Configuration), ` Setup+0x45B `, 1 B\.

BIOS help: Enable/Disable Config TDP\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Lock the Config TDP Control register

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Allow reconfiguration of TDP levels base on current power and thermal delivery capabilities of the system\.

Factory value: ` "TDP NOMINAL" `\.

Values:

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

Redirects the BIOS console to a serial port (terminal, Windows EMS)\. (manual p\. 38)

BIOS help: Console Redirection Enable or Disable\.

Factory value: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.console-redirection-0x47b



**Console Redirection** (menu Serial Port Console Redirection), ` Setup+0x47B `, 1 B\.

Redirects the BIOS console to a serial port (terminal, Windows EMS)\. (manual p\. 38)

BIOS help: Console Redirection Enable or Disable\.

Factory value: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.console-redirection-0x48a



**Console Redirection** (menu Serial Port Console Redirection), ` Setup+0x48A `, 1 B\.

Redirects the BIOS console to a serial port (terminal, Windows EMS)\. (manual p\. 38)

BIOS help: Console Redirection Enable or Disable\.

Factory value: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cooling-mode-policy



**Cooling Mode Policy** (menu Policy Configuration), ` Setup+0x466 `, 1 B\.

BIOS help: Enable/Disable Cooling Mode Policy\.

Factory value: ` "Enabled" `\.

Values:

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

AES-NI instructions for hardware encryption\.

BIOS help: Enable/Disable CPU Advanced Encryption Standard instructions

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cpu-c-states



**CPU C states** (menu CPU Configuration), ` Setup+0x051 `, 1 B\.

Enables CPU power-saving states C3 and deeper\.

BIOS help: Enable or disable CPU C states

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cpu-c10-report



**CPU C10 report** (menu CPU Configuration), ` Setup+0x067 `, 1 B\.

BIOS help: Enable/Disable CPU C10 report to OS

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable/Disable CPU C3 report to OS

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable/Disable CPU C6 report to OS

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable/Disable CPU C7 report to OS

Factory value: ` "CPU C7s" `\.

Values:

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

BIOS help: Enable/Disable CPU C8 report to OS

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable/Disable CPU C9 report to OS

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cpu-energy-read



**CPU Energy Read** (menu without title), ` Setup+0x22A `, 1 B\.

BIOS help: CPU Energy Read Enable

Factory value: true\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cpu-power-limit1



**Cpu Power Limit1** (menu CPU Configuration), ` Setup+0x04B `, 1 B\.

BIOS help: Cpu Power Limit1 value

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cpu-power-limit1-time



**Cpu Power Limit1 Time** (menu CPU Configuration), ` Setup+0x04D `, 1 B\.

BIOS help: Time window which the Power Limit1 is maintained\.

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cpu-power-limit2



**Cpu Power Limit2** (menu CPU Configuration), ` Setup+0x04C `, 1 B\.

BIOS help: Cpu Power Limit2 value

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cpu-power-limit3



**Cpu Power Limit3** (menu CPU Configuration), ` Setup+0x07A `, 1 B\.

BIOS help: Cpu Power Limit3 value

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cpu-power-limit3-duty-cycle



**Cpu Power Limit3 Duty Cycle** (menu CPU Configuration), ` Setup+0x07C `, 1 B\.

BIOS help: Specify the duty cycle in percentage that the CPU is required to maintain over the configured Power Limit3 time windows\.

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 100 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cpu-power-limit3-time



**Cpu Power Limit3 Time** (menu CPU Configuration), ` Setup+0x07B `, 1 B\.

BIOS help: Time window which the Power Limit3 is maintained\.

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cpu-sa-audio-device-b0-d3-f0



**CPU SA Audio Device (B0:D3:F0)** (menu System Agent (SA) Configuration), ` Setup+0x312 `, 1 B\.

BIOS help: Enable or disable CPU SA Audio Device\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cpu-temp-read



**CPU Temp Read** (menu without title), ` Setup+0x229 `, 1 B\.

BIOS help: CPU Temperature Read Enable

Factory value: true\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.critical-battery-wake-threshold



**Critical battery wake threshold** (menu without title), ` Setup+0x3B9 `, 1 B\.

BIOS help: Wake by critical battery event when battery capacity reached the threshold \[0 - 100]\.

Factory value: ` 10 `\.



*Type:*
null or integer between 0 and 100 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.critical-policy



**Critical Policy** (menu Policy Configuration), ` Setup+0x465 `, 1 B\.

BIOS help: Enable/Disable Critical Policy\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: This value controls the temperature of the ACPI Critical Thermal Trip Point\.

Factory value: ` "103 C" `\.

Values:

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

BIOS help: This value controls the temperature of the ACPI Critical Thermal Trip Point\.

Factory value: ` "103 C" `\.

Values:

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

BIOS help: This value controls the temperature of the ACPI Critical Thermal Trip Point\.

Factory value: ` "103 C" `\.

Values:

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

BIOS help: This value controls the temperature of the ACPI Critical Thermal Trip Point\.

Factory value: ` "103 C" `\.

Values:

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

BIOS help: This value controls the temperature of the ACPI Critical Thermal Trip Point\.

Factory value: ` "103 C" `\.

Values:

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

BIOS help: This value controls the temperature of the ACPI Critical Thermal Trip Point\.

Factory value: ` "103 C" `\.

Values:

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

BIOS help: This value controls the temperature of the ACPI Critical Thermal Trip Point\.

Factory value: ` "103 C" `\.

Values:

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

BIOS help: Limit PL1 (Power Limit 1) while in Connected Standby

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: PL1 value is in milliwatts with 125 step value

Factory value: ` 4500 `\.



*Type:*
null or integer between 3000 and 20000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.cto-pci-express-root-port-1



**CTO** (menu PCI Express Root Port 1), ` Setup+0x0CC `, 1 B\.

BIOS help: Enable or disable PCI Express Completion Timer TO\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Completion Timer TO\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Completion Timer TO\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Completion Timer TO\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Completion Timer TO\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Completion Timer TO\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Completion Timer TO\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Completion Timer TO\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enables/Disables the Cypress Touchpad

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: D0 delay

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 10000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.d0-delay-0x288



**D0 delay** (menu LPSS Configuration), ` Setup+0x288 `, 2 B\.

BIOS help: D0 delay

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 10000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.data-bits-0x471



**Data Bits** (menu without title), ` Setup+0x471 `, 1 B\.

BIOS help: Data Bits

Factory value: ` "8" `\.

Values:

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

BIOS help: Data Bits

Factory value: ` "8" `\.

Values:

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

BIOS help: DDR Power Limit1 value

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ddr-power-limit1-time



**DDR Power Limit1 Time** (menu CPU Configuration), ` Setup+0x050 `, 1 B\.

BIOS help: Time window which the DDR Power Limit1 is maintained\.

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ddr-power-limit2



**DDR Power Limit2** (menu CPU Configuration), ` Setup+0x04F `, 1 B\.

BIOS help: DDR Power Limit2 value

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ddr-powerdown-and-idle-counter



**DDR PowerDown and idle counter** (menu Memory Power and Thermal Throttling), ` Setup+0x33E `, 1 B\.

BIOS help: BIOS: BIOS is in countrol of DDR CKE mode and idle timer value\. PCODE: pcode will manage the modes\.

Factory value: ` "BIOS" `\.

Values:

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

BIOS help: For LPDDR Only: BIOS: BIOS is in control of DDR CKE mode and idle timer value\. PCODE: pcode will manage the modes\.

Factory value: ` "PCODE" `\.

Values:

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

BIOS help: The value of ns to wait for switch DDR voltage, minimum 20ns\.

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 3000000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ddr-selection



**DDR Selection** (menu without title), ` Setup+0x332 `, 1 B\.

BIOS help: DDR3 or DDR3L Selection\.

Factory value: ` "DDR3" `\.

Values:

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

BIOS help: Enable/Disable Cpu debug feature\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Lock Cpu debug feature setting\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Configure the DeepSx Mode configuration\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Configure the DeepSx Mode configuration\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Post Report Wait Time: 0 ~ 10 Seconds

Factory value: ` "0" `\.

Values:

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

BIOS help: Summary Screen Wait Time: 0 ~ 10 Seconds

Factory value: ` "5" `\.

Values:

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

BIOS help: Detect Non-Compliance PCI Express Device in PEG

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Detect Non-Compliance PCI Express Device\. If enable, it will take more time at POST time\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Detect Non-Compliance PCI Express Device\. If enable, it will take more time at POST time\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Detect Non-Compliance PCI Express Device\. If enable, it will take more time at POST time\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Detect Non-Compliance PCI Express Device\. If enable, it will take more time at POST time\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Detect Non-Compliance PCI Express Device\. If enable, it will take more time at POST time\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Detect Non-Compliance PCI Express Device\. If enable, it will take more time at POST time\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Detect Non-Compliance PCI Express Device\. If enable, it will take more time at POST time\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Detect Non-Compliance PCI Express Device\. If enable, it will take more time at POST time\.

Factory value: ` "Disabled" `\.

Values:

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

How long to wait for a device to report to the controller\. Auto = 100 ms for a root port, per descriptor for hubs\. (manual p\. 35)

BIOS help: Maximum time the device will take before it properly reports itself to the Host Controller\. ‘Auto’ uses default value: for a Root port it is 100 ms, for a Hub port the delay is taken from Hub descriptor\.

Factory value: ` "Auto" `\.

Values:

 - ` "Auto" ` = 0: default values
 - ` "Manual" ` = 1: time given in seconds



*Type:*
null or one of “Auto”, “Manual”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.device-power-up-delay-in-seconds



**Device power-up delay in seconds** (menu USB Configuration), ` UsbSupport+0x01D `, 1 B\.

BIOS help: Delay range is 1…40 seconds, in one second increments

Factory value: not given\.



*Type:*
null or integer between 1 and 40 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.device-reset-time-out



**Device reset time-out** (menu USB Configuration), ` UsbSupport+0x008 `, 1 B\.

Limit of the Start Unit command for USB disks\. (manual p\. 35)

BIOS help: USB mass storage device Start Unit command time-out\.

Factory value: ` "20 sec" `\.

Values:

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

BIOS help: mSata for RTD3

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: mSata for RTD3

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: mSata for RTD3

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: mSata for RTD3

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dimm-alert



**DIMM Alert** (menu without title), ` Setup+0x230 `, 1 B\.

BIOS help: DIMM Alert pin enable

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: DIMM Exit Mode Control

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Select DIMM timing profile that should be used\.

Factory value: ` "Default DIMM profile" `\.

Values:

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

BIOS help: DIMM1 Thermal Sensor Read Enable

Factory value: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dimm2-ts-read



**DIMM2 TS READ** (menu Platform Thermal Configuration), ` Setup+0x235 `, 1 B\.

BIOS help: DIMM2 Thermal Sensor Read Enable

Factory value: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dimm3-ts-read



**DIMM3 TS READ** (menu Platform Thermal Configuration), ` Setup+0x236 `, 1 B\.

BIOS help: DIMM3 Thermal Sensor Read Enable

Factory value: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dimm4-ts-read



**DIMM4 TS READ** (menu Platform Thermal Configuration), ` Setup+0x237 `, 1 B\.

BIOS help: DIMM4 Thermal Sensor Read Enable

Factory value: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.disable-me



**Disable ME** (menu AMT Configuration), ` Setup+0x3DF `, 1 B\.

Temporarily turns Intel ME off (soft disable)\. (manual p\. 33)

BIOS help: Set ME to Soft Temporary Disabled\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: ME running
 - ` "Enabled" ` = 1: ME temporarily off



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.display-logic



**Display Logic** (menu PCH-IO Configuration), ` Setup+0x08E `, 1 B\.

BIOS help: Enable or disable the PCH Display logic\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable/Disable the Display participant\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable Dll Weak lock support\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enables/Disables the LPSS Controller

Factory value: ` "Auto (depends on OS)" `\.

Values:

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

BIOS help: Configure the De-emphasis control on DMI

Factory value: ` "-6 dB" `\.

Values:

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

BIOS help: Enable DMI Extended Synchronization\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable DMI Gen 2/nAuto means Disabled for IVB A0 MB/DT and IVB B0 MB, Enabled for other CPUs\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Enable/Disable DMI IOT

Factory value: ` "Disabled" `\.

Values:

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

Power saving of the DMI link between CPU and PCH\. (manual p\. 45)

BIOS help: Enable or disable the control of Active State Power Management on SA side of the DMI Link\.

Factory value: ` "L0sL1" `\.

Values:

 - ` "Disabled" ` = 0: off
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

Power saving of the DMI link between CPU and PCH\. (manual p\. 45)

BIOS help: The control of Active State Power Management on both NB side and SB side of the DMI Link\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dmi-link-extended-synch-control



**DMI Link Extended Synch Control** (menu PCI Express Configuration), ` Setup+0x096 `, 1 B\.

Extended synchronization of the DMI link\. (manual p\. 45)

BIOS help: The control of Extended Synch on SB side of the DMI Link\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.dmi-peg-ratio-iccadvancedsetupdatavar-0x040



**DMI/PEG Ratio** (menu without title), ` IccAdvancedSetupDataVar+0x040 `, 1 B\.

BIOS help: DMI/PEG Ratio Help

Factory value: ` "5:5" `\.

Values:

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



**DMI/PEG Ratio** (menu without title), ` IccAdvancedSetupDataVar+0x041 `, 1 B\.

BIOS help: DMI/PEG Ratio Help

Factory value: ` "5:5" `\.

Values:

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



**DMI/PEG Ratio** (menu without title), ` IccAdvancedSetupDataVar+0x042 `, 1 B\.

BIOS help: DMI/PEG Ratio Help

Factory value: ` "5:5" `\.

Values:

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



**DMI/PEG Ratio** (menu without title), ` IccAdvancedSetupDataVar+0x043 `, 1 B\.

BIOS help: DMI/PEG Ratio Help

Factory value: ` "5:5" `\.

Values:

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



**DMI/PEG Ratio** (menu without title), ` IccAdvancedSetupDataVar+0x044 `, 1 B\.

BIOS help: DMI/PEG Ratio Help

Factory value: ` "5:5" `\.

Values:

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



**DMI/PEG Ratio** (menu without title), ` IccAdvancedSetupDataVar+0x045 `, 1 B\.

BIOS help: DMI/PEG Ratio Help

Factory value: ` "5:5" `\.

Values:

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



**DMI/PEG Ratio** (menu without title), ` IccAdvancedSetupDataVar+0x046 `, 1 B\.

BIOS help: DMI/PEG Ratio Help

Factory value: ` "5:5" `\.

Values:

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



**DMI/PEG Ratio** (menu without title), ` IccAdvancedSetupDataVar+0x047 `, 1 B\.

BIOS help: DMI/PEG Ratio Help

Factory value: ` "5:5" `\.

Values:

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

BIOS help: Enable or disable DMI Vc1

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable DMI Vcm

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable or disable DMI Vcp

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable/Disable Intel Dynamic Platform Thermal Framework

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Sets the system driver order

Factory value: ` 0 `\.

Values:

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

How much RAM the integrated graphics reserves permanently at boot\. (manual p\. 41)

BIOS help: Select DVMT 5\.0 Pre-Allocated (Fixed) Graphics Memory size used by the Internal Graphics Device\.

Factory value: ` "32M" `\.

Values:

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

How much RAM the graphics may use dynamically in total\. (manual p\. 41)

BIOS help: Select DVMT5\.0 Total Graphic Memory size used by the Internal Graphics Device\.

Factory value: ` "256M" `\.

Values:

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

BIOS help: Count 1 to 10 for Algorithm Selection

Factory value: ` 1 `\.



*Type:*
null or integer between 1 and 10 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ec-cs-debug-light



**EC CS Debug Light** (menu Platform Misc Configuration), ` Setup+0x427 `, 1 B\.

BIOS help: When EC enters Low Power S0 Idle State, the CAPS LOCK light will be turned on

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Count 1 to 20 for a range of 1 watt to 20 watts

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ec-imanager-watchdog-irq



**EC iManager WatchDog IRQ** (menu Embeded Controller Configuration), ` Setup+0x3EF `, 1 B\.

Interrupt used by the watchdog in the EC (iManager)\. (manual p\. 36)

BIOS help: Select Irq Number eBrain WatchDog

Factory value: ` "IRQ5" `\.

Values:

 - ` "Disable" ` = 0: no interrupt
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

BIOS help: Sends EC notification of Low Power S0 Idle State

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Count 1 to 255 for a range of 10ms to 2\.55 seconds (1 count = 10ms)

Factory value: ` 1 `\.



*Type:*
null or integer between 1 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ec-power-saving-mode



**EC Power Saving Mode** (menu Embeded Controller Configuration), ` Setup+0x3F0 `, 1 B\.

Board power draw in the off state\. (manual p\. 36)

BIOS help: Select EC Power Saving Mode

Factory value: ` "Normal" `\.

Values:

 - ` "Normal" ` = 0: normal mode (e\.g\. Wake on LAN)
 - ` "Deep Sleep" ` = 1: lowest power draw, some wake sources do not work



*Type:*
null or one of “Normal”, “Deep Sleep”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ec-turbo-control-mode



**EC Turbo Control Mode** (menu PCH-IO Configuration), ` Setup+0x23A `, 1 B\.

BIOS help: Enable or disable EC Turbo Control mode

Factory value: ` "Disabled" `\.

Values:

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

Watchdog in the EC that restarts the machine when its time runs out unless the OS refreshes it\. (manual p\. 36)

BIOS help: Select Watch Dog timer you needs\.

Factory value: ` "Disable" `\.

Values:

 - ` "Disable" ` = 0: off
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

BIOS help: Enable or disable DDR Ecc Support

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enables/Disables the EETI Touch Panel

Factory value: ` "Disabled" `\.

Values:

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

The BIOS hands the EHCI controller to the OS even without being asked (workaround for OSes without support)\. (manual p\. 35)

BIOS help: This is a workaround for OSes without EHCI hand-off support\. The EHCI ownership change should be claimed by EHCI driver\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.eist



**EIST** (menu CPU Configuration), ` Setup+0x049 `, 1 B\.

Enhanced Intel SpeedStep: the OS changes CPU frequency and voltage with the load\.

BIOS help: Enable/Disable Intel SpeedStep

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.elantech-touchpad



**Elantech TouchPad** (menu LPSS Configuration), ` Setup+0x252 `, 1 B\.

BIOS help: Enables/Disables the Elantech TouchPad

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enables/Disables the Elantech TouchPanel

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Optimize between performance and power savings\.

Factory value: ` "Performance" `\.

Values:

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

BIOS help: Range \[7;0]= \[7\.3;931\.3]] in pJ\.

Factory value: ` 4 `\.



*Type:*
null or integer between 0 and 7 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.enh-interleave-support



**Enh Interleave Support** (menu Memory Configuration), ` Setup+0x33F `, 1 B\.

BIOS help: Enable or disable Enhanced Interleave support\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enhanced C1 state

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Request that platform enter Intel® AT Suspend Mode

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable RTC wake timer at S3 entry\. Value range from 0(Immediately) to 120 minutes\.

Factory value: ` 10 `\.



*Type:*
null or integer between 0 and 120 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.entry-on-s3-critical-battery-wake



**Entry on S3 Critical Battery Wake** (menu without title), ` Setup+0x3B8 `, 1 B\.

BIOS help: RapidStart invocation upon critical battery wake\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: RapidStart invocation upon S3 RTC wake\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: The margin search error target value \[1…65535]\.

Factory value: ` 1 `\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.execute-disable-bit



**Execute Disable Bit** (menu CPU Configuration), ` Setup+0x034 `, 1 B\.

Page protection against code execution (NX/XD)\. (manual p\. 30)

BIOS help: XD can prevent certain classes of malicious buffer overflow attacks when combined with a supporting OS (Windows Server 2003 SP1, Windows XP SP2, SuSE Linux 9\.2, RedHat Enterprise 3 Update 3\.)

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.exhaust-fan-device



**Exhaust Fan Device** (menu DPTF Configuration), ` Setup+0x448 `, 1 B\.

BIOS help: Enable/Disable Exhaust Fan Thermal Device\.

Factory value: ` "Enabled" `\.

Values:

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

Extended link synchronization (longer training sequence, for measurements)\. (manual p\. 26)

BIOS help: If ENABLED allows generation of Extended Synchronization patterns\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.extended-tag



**Extended Tag** (menu PCI Express Settings), ` Setup+0x006 `, 1 B\.

Allows 8-bit transaction tags, i\.e\. more outstanding requests at once\. (manual p\. 26)

BIOS help: If ENABLED allows Device to use 8-bit Tag field as a requester\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.extern-therm-status



**Extern Therm Status** (menu Memory Thermal Reporting), ` Setup+0x34F `, 1 B\.

BIOS help: Enable: The value from EXTTS is used, Disabled: Pcode ignores the EXTTS\.

Factory value: ` "Disabled" `\.

Values:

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

Marks the port as external eSATA\. (manual p\. 31)

BIOS help: External SATA Support\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.external-sata-0x1e8



**External SATA** (menu SATA Configuration), ` Setup+0x1E8 `, 1 B\.

Marks the port as external eSATA\. (manual p\. 31)

BIOS help: External SATA Support\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.external-sata-0x1e9



**External SATA** (menu SATA Configuration), ` Setup+0x1E9 `, 1 B\.

Marks the port as external eSATA\. (manual p\. 31)

BIOS help: External SATA Support\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.external-sata-0x1ea



**External SATA** (menu SATA Configuration), ` Setup+0x1EA `, 1 B\.

Marks the port as external eSATA\. (manual p\. 31)

BIOS help: External SATA Support\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.external-sata-0x1eb



**External SATA** (menu SATA Configuration), ` Setup+0x1EB `, 1 B\.

Marks the port as external eSATA\. (manual p\. 31)

BIOS help: External SATA Support\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.external-sata-0x1ec



**External SATA** (menu SATA Configuration), ` Setup+0x1EC `, 1 B\.

Marks the port as external eSATA\. (manual p\. 31)

BIOS help: External SATA Support\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.extra-bus-reserved-pci-express-root-port-1



**Extra Bus Reserved** (menu PCI Express Root Port 1), ` Setup+0x15C `, 1 B\.

BIOS help: Extra Bus Reserved (0-7) for bridges behind this Root Bridge\.

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 7 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.extra-bus-reserved-pci-express-root-port-2



**Extra Bus Reserved** (menu PCI Express Root Port 2), ` Setup+0x15D `, 1 B\.

BIOS help: Extra Bus Reserved (0-7) for bridges behind this Root Bridge\.

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 7 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.extra-bus-reserved-pci-express-root-port-3



**Extra Bus Reserved** (menu PCI Express Root Port 3), ` Setup+0x15E `, 1 B\.

BIOS help: Extra Bus Reserved (0-7) for bridges behind this Root Bridge\.

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 7 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.extra-bus-reserved-pci-express-root-port-4



**Extra Bus Reserved** (menu PCI Express Root Port 4), ` Setup+0x15F `, 1 B\.

BIOS help: Extra Bus Reserved (0-7) for bridges behind this Root Bridge\.

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 7 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.extra-bus-reserved-pci-express-root-port-5



**Extra Bus Reserved** (menu PCI Express Root Port 5), ` Setup+0x160 `, 1 B\.

BIOS help: Extra Bus Reserved (0-7) for bridges behind this Root Bridge\.

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 7 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.extra-bus-reserved-pci-express-root-port-6



**Extra Bus Reserved** (menu PCI Express Root Port 6), ` Setup+0x161 `, 1 B\.

BIOS help: Extra Bus Reserved (0-7) for bridges behind this Root Bridge\.

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 7 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.extra-bus-reserved-pci-express-root-port-7



**Extra Bus Reserved** (menu PCI Express Root Port 7), ` Setup+0x162 `, 1 B\.

BIOS help: Extra Bus Reserved (0-7) for bridges behind this Root Bridge\.

Factory value: ` 7 `\.



*Type:*
null or integer between 0 and 7 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.extra-bus-reserved-pci-express-root-port-8



**Extra Bus Reserved** (menu PCI Express Root Port 8), ` Setup+0x163 `, 1 B\.

BIOS help: Extra Bus Reserved (0-7) for bridges behind this Root Bridge\.

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 7 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.extts-via-ts-on-board



**EXTTS\# via TS-on-Board** (menu Memory Thermal Configuration), ` Setup+0x348 `, 1 B\.

BIOS help: Enable or disable routing TS-on-Board’s ALERT\# and THERM\# to EXTTS\# pins on the PCH\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable routing TS-on-DIMM’s ALERT\# to EXTTS\# pin on the PCH\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable the Fan1 device\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable the Fan2 device\.

Factory value: ` "Enabled" `\.

Values:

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

Fast boot: only the devices needed to start the selected option are initialized\.

BIOS help: Enables or disables boot with initialization of a minimal set of devices required to launch active boot option\. Has no effect for BBS boot options\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fast-boot-test-mode



**Fast Boot Test Mode** (menu without title), ` Setup+0x01F `, 1 B\.

BIOS help: Attempt to boot with \\EFI\\Dp\\BootX64\.efi when fastboot enabled\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: FastSpeed SCL High

Factory value: ` 72 `\.



*Type:*
null or integer between 6 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fastspeed-scl-high-0x278



**FastSpeed SCL High** (menu LPSS Configuration), ` Setup+0x278 `, 2 B\.

BIOS help: FastSpeed SCL High

Factory value: ` 72 `\.



*Type:*
null or integer between 6 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fastspeed-scl-hold-0x264



**FastSpeed SCL Hold** (menu LPSS Configuration), ` Setup+0x264 `, 2 B\.

BIOS help: FastSpeed SCL Hold

Factory value: ` 9 `\.



*Type:*
null or integer between 1 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fastspeed-scl-hold-0x27c



**FastSpeed SCL Hold** (menu LPSS Configuration), ` Setup+0x27C `, 2 B\.

BIOS help: FastSpeed SCL Hold

Factory value: ` 9 `\.



*Type:*
null or integer between 1 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fastspeed-scl-low-0x262



**FastSpeed SCL Low** (menu LPSS Configuration), ` Setup+0x262 `, 2 B\.

BIOS help: FastSpeed SCL Low

Factory value: ` 160 `\.



*Type:*
null or integer between 8 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fastspeed-scl-low-0x27a

**FastSpeed SCL Low** (menu LPSS Configuration), ` Setup+0x27A `, 2 B\.

BIOS help: FastSpeed SCL Low

Factory value: ` 160 `\.



*Type:*
null or integer between 8 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fastspeedplus-scl-high-0x266



**FastSpeedPlus SCL High** (menu LPSS Configuration), ` Setup+0x266 `, 2 B\.

BIOS help: FastSpeedPlus SCL High

Factory value: ` 29 `\.



*Type:*
null or integer between 6 and 65525 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fastspeedplus-scl-high-0x27e



**FastSpeedPlus SCL High** (menu LPSS Configuration), ` Setup+0x27E `, 2 B\.

BIOS help: FastSpeedPlus SCL High

Factory value: ` 29 `\.



*Type:*
null or integer between 6 and 65525 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fastspeedplus-scl-hold-0x26a



**FastSpeedPlus SCL Hold** (menu LPSS Configuration), ` Setup+0x26A `, 2 B\.

BIOS help: FastSpeedPlus SCL Hold

Factory value: ` 5 `\.



*Type:*
null or integer between 1 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fastspeedplus-scl-hold-0x282



**FastSpeedPlus SCL Hold** (menu LPSS Configuration), ` Setup+0x282 `, 2 B\.

BIOS help: FastSpeedPlus SCL Hold

Factory value: ` 5 `\.



*Type:*
null or integer between 1 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fastspeedplus-scl-low-0x268



**FastSpeedPlus SCL Low** (menu LPSS Configuration), ` Setup+0x268 `, 2 B\.

BIOS help: FastSpeedPlus SCL Low

Factory value: ` 50 `\.



*Type:*
null or integer between 8 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.fastspeedplus-scl-low-0x280



**FastSpeedPlus SCL Low** (menu LPSS Configuration), ` Setup+0x280 `, 2 B\.

BIOS help: FastSpeedPlus SCL Low

Factory value: ` 50 `\.



*Type:*
null or integer between 8 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.favor-timing-magin



**Favor Timing Magin** (menu NB PCIe Configuration), ` Setup+0x2CF `, 1 B\.

BIOS help: If enabled, preset search should pick Timing Margin in case of a tie with Voltage Margin\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Device Fatal Error Reporting\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Device Fatal Error Reporting\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Device Fatal Error Reporting\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Device Fatal Error Reporting\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Device Fatal Error Reporting\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Device Fatal Error Reporting\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Device Fatal Error Reporting\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Device Fatal Error Reporting\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.flow-control-0x477



**Flow Control** (menu without title), ` Setup+0x477 `, 1 B\.

Flow control on the serial console\.

BIOS help: Flow control can prevent data loss from buffer overflow\. When sending data, if the receiving buffers are full, a ‘stop’ signal can be sent to stop the data flow\. Once the buffers are empty, a ‘start’ signal can be sent to re-start the flow\. Hardware flow control uses two wires to send start/stop signals\.

Factory value: ` "None" `\.

Values:

 - ` "None" ` = 0: none
 - ` "Hardware RTS/CTS" ` = 1: hardware



*Type:*
null or one of “None”, “Hardware RTS/CTS”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.flow-control-com0



**Flow Control** (menu COM0), ` Setup+0x476 `, 1 B\.

Flow control on the serial console\.

BIOS help: Flow control can prevent data loss from buffer overflow\. When sending data, if the receiving buffers are full, a ‘stop’ signal can be sent to stop the data flow\. Once the buffers are empty, a ‘start’ signal can be sent to re-start the flow\. Hardware flow control uses two wires to send start/stop signals\.

Factory value: ` "None" `\.

Values:

 - ` "None" ` = 0: none
 - ` "Hardware RTS/CTS" ` = 1: hardware



*Type:*
null or one of “None”, “Hardware RTS/CTS”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.flow-control-console-redirection-settings



**Flow Control** (menu Console Redirection Settings), ` Setup+0x48E `, 1 B\.

Flow control on the serial console\.

BIOS help: Flow control can prevent data loss from buffer overflow\. When sending data, if the receiving buffers are full, a ‘stop’ signal can be sent to stop the data flow\. Once the buffers are empty, a ‘start’ signal can be sent to re-start the flow\. Hardware flow control uses two wires to send start/stop signals\.

Factory value: ` "None" `\.

Values:

 - ` "None" ` = 0: none
 - ` "Hardware RTS/CTS" ` = 1: hardware
 - ` "Software Xon/Xoff" ` = 2



*Type:*
null or one of “None”, “Hardware RTS/CTS”, “Software Xon/Xoff”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.force-cold-reset



**Force Cold Reset** (menu without title), ` Setup+0x32A `, 1 B\.

BIOS help: Force cold reset or choose MRC cold reset mode, when cold boot is required during MRC execution\. Note: If ME 5\.0MB is present, Force cold reset is required!

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Selects the desired fTPM solution to be used\.

Factory value: ` "GPDMA Work-Around" `\.

Values:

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

BIOS help: UPON REQUEST - GA20 can be disabled using BIOS services\. ALWAYS - do not allow disabling GA20; this option is useful when any RT code is executed above 1MB\.

Factory value: ` "Upon Request" `\.

Values:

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

BIOS help: Enable or disable GDXC

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Lane 0 End point Hint value for Gen3 Equalization\.

Factory value: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-hint-lane-1



**Gen3 End point Hint Lane 1** (menu PEG Gen3 Endpoint Hint Value each Lane), ` Setup+0x2F5 `, 1 B\.

BIOS help: Lane 1 End point Hint value for Gen3 Equalization\.

Factory value: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-hint-lane-10



**Gen3 End point Hint Lane 10** (menu PEG Gen3 Endpoint Hint Value each Lane), ` Setup+0x2FE `, 1 B\.

BIOS help: Lane 10 End point Hint value for Gen3 Equalization\.

Factory value: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-hint-lane-11



**Gen3 End point Hint Lane 11** (menu PEG Gen3 Endpoint Hint Value each Lane), ` Setup+0x2FF `, 1 B\.

BIOS help: Lane 11 End point Hint value for Gen3 Equalization\.

Factory value: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-hint-lane-12



**Gen3 End point Hint Lane 12** (menu PEG Gen3 Endpoint Hint Value each Lane), ` Setup+0x300 `, 1 B\.

BIOS help: Lane 12 End point Hint value for Gen3 Equalization\.

Factory value: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-hint-lane-13



**Gen3 End point Hint Lane 13** (menu PEG Gen3 Endpoint Hint Value each Lane), ` Setup+0x301 `, 1 B\.

BIOS help: Lane 13 End point Hint value for Gen3 Equalization\.

Factory value: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-hint-lane-14



**Gen3 End point Hint Lane 14** (menu PEG Gen3 Endpoint Hint Value each Lane), ` Setup+0x302 `, 1 B\.

BIOS help: Lane 14 End point Hint value for Gen3 Equalization\.

Factory value: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-hint-lane-15



**Gen3 End point Hint Lane 15** (menu PEG Gen3 Endpoint Hint Value each Lane), ` Setup+0x303 `, 1 B\.

BIOS help: Lane 15 End point Hint value for Gen3 Equalization\.

Factory value: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-hint-lane-2



**Gen3 End point Hint Lane 2** (menu PEG Gen3 Endpoint Hint Value each Lane), ` Setup+0x2F6 `, 1 B\.

BIOS help: Lane 2 End point Hint value for Gen3 Equalization\.

Factory value: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-hint-lane-3



**Gen3 End point Hint Lane 3** (menu PEG Gen3 Endpoint Hint Value each Lane), ` Setup+0x2F7 `, 1 B\.

BIOS help: Lane 3 End point Hint value for Gen3 Equalization\.

Factory value: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-hint-lane-4



**Gen3 End point Hint Lane 4** (menu PEG Gen3 Endpoint Hint Value each Lane), ` Setup+0x2F8 `, 1 B\.

BIOS help: Lane 4 End point Hint value for Gen3 Equalization\.

Factory value: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-hint-lane-5



**Gen3 End point Hint Lane 5** (menu PEG Gen3 Endpoint Hint Value each Lane), ` Setup+0x2F9 `, 1 B\.

BIOS help: Lane 5 End point Hint value for Gen3 Equalization\.

Factory value: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-hint-lane-6



**Gen3 End point Hint Lane 6** (menu PEG Gen3 Endpoint Hint Value each Lane), ` Setup+0x2FA `, 1 B\.

BIOS help: Lane 6 End point Hint value for Gen3 Equalization\.

Factory value: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-hint-lane-7



**Gen3 End point Hint Lane 7** (menu PEG Gen3 Endpoint Hint Value each Lane), ` Setup+0x2FB `, 1 B\.

BIOS help: Lane 7 End point Hint value for Gen3 Equalization\.

Factory value: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-hint-lane-8



**Gen3 End point Hint Lane 8** (menu PEG Gen3 Endpoint Hint Value each Lane), ` Setup+0x2FC `, 1 B\.

BIOS help: Lane 8 End point Hint value for Gen3 Equalization\.

Factory value: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-hint-lane-9



**Gen3 End point Hint Lane 9** (menu PEG Gen3 Endpoint Hint Value each Lane), ` Setup+0x2FD `, 1 B\.

BIOS help: Lane 9 End point Hint value for Gen3 Equalization\.

Factory value: ` 2 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-0



**Gen3 End point Preset Lane 0** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2E4 `, 1 B\.

BIOS help: Lane 0 End point preset value for Gen3 Equalization\.

Factory value: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-1



**Gen3 End point Preset Lane 1** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2E5 `, 1 B\.

BIOS help: Lane 1 End point preset value for Gen3 Equalization\.

Factory value: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-10



**Gen3 End point Preset Lane 10** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2EE `, 1 B\.

BIOS help: Lane 10 End point preset value for Gen3 Equalization\.

Factory value: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-11



**Gen3 End point Preset Lane 11** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2EF `, 1 B\.

BIOS help: Lane 11 End point preset value for Gen3 Equalization\.

Factory value: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-12



**Gen3 End point Preset Lane 12** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2F0 `, 1 B\.

BIOS help: Lane 12 End point preset value for Gen3 Equalization\.

Factory value: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-13



**Gen3 End point Preset Lane 13** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2F1 `, 1 B\.

BIOS help: Lane 13 End point preset value for Gen3 Equalization\.

Factory value: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-14



**Gen3 End point Preset Lane 14** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2F2 `, 1 B\.

BIOS help: Lane 14 End point preset value for Gen3 Equalization\.

Factory value: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-15



**Gen3 End point Preset Lane 15** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2F3 `, 1 B\.

BIOS help: Lane 15 End point preset value for Gen3 Equalization\.

Factory value: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-2



**Gen3 End point Preset Lane 2** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2E6 `, 1 B\.

BIOS help: Lane 2 End point preset value for Gen3 Equalization\.

Factory value: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-3



**Gen3 End point Preset Lane 3** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2E7 `, 1 B\.

BIOS help: Lane 3 Endpoint preset value for Gen3 Equalization\.

Factory value: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-4



**Gen3 End point Preset Lane 4** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2E8 `, 1 B\.

BIOS help: Lane 4 End point preset value for Gen3 Equalization\.

Factory value: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-5



**Gen3 End point Preset Lane 5** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2E9 `, 1 B\.

BIOS help: Lane 5 End point preset value for Gen3 Equalization\.

Factory value: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-6



**Gen3 End point Preset Lane 6** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2EA `, 1 B\.

BIOS help: Lane 6 End point preset value for Gen3 Equalization\.

Factory value: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-7



**Gen3 End point Preset Lane 7** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2EB `, 1 B\.

BIOS help: Lane 7 End point preset value for Gen3 Equalization\.

Factory value: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-8



**Gen3 End point Preset Lane 8** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2EC `, 1 B\.

BIOS help: Lane 8 End point preset value for Gen3 Equalization\.

Factory value: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-end-point-preset-lane-9



**Gen3 End point Preset Lane 9** (menu PEG Gen3 Endpoint Preset Value each Lane), ` Setup+0x2ED `, 1 B\.

BIOS help: Lane 9 End point preset value for Gen3 Equalization\.

Factory value: ` 7 `\.



*Type:*
null or integer between 0 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-eq-phase-2



**Gen3 Eq Phase 2** (menu NB PCIe Configuration), ` Setup+0x2C6 `, 1 B\.

BIOS help: Perform PEG Gen3 Equalization Phase 2

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Perform PEG Gen3 Preset Search algorithm, on IVB C0 and Later\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Lane 0 Root port preset value for Gen3 Equalization\.

Factory value: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-root-port-preset-lane-1



**Gen3 Root Port Preset Lane 1** (menu PEG Gen3 Root Port Preset Value for each Lane), ` Setup+0x2D5 `, 1 B\.

BIOS help: Lane 1 Root port preset value for Gen3 Equalization\.

Factory value: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-root-port-preset-lane-10



**Gen3 Root Port Preset Lane 10** (menu PEG Gen3 Root Port Preset Value for each Lane), ` Setup+0x2DE `, 1 B\.

BIOS help: Lane 10 Root port preset value for Gen3 Equalization\.

Factory value: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-root-port-preset-lane-11



**Gen3 Root Port Preset Lane 11** (menu PEG Gen3 Root Port Preset Value for each Lane), ` Setup+0x2DF `, 1 B\.

BIOS help: Lane 11 Root port preset value for Gen3 Equalization\.

Factory value: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-root-port-preset-lane-12



**Gen3 Root Port Preset Lane 12** (menu PEG Gen3 Root Port Preset Value for each Lane), ` Setup+0x2E0 `, 1 B\.

BIOS help: Lane 12 Root port preset value for Gen3 Equalization\.

Factory value: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-root-port-preset-lane-13



**Gen3 Root Port Preset Lane 13** (menu PEG Gen3 Root Port Preset Value for each Lane), ` Setup+0x2E1 `, 1 B\.

BIOS help: Lane 13 Root port preset value for Gen3 Equalization\.

Factory value: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-root-port-preset-lane-14



**Gen3 Root Port Preset Lane 14** (menu PEG Gen3 Root Port Preset Value for each Lane), ` Setup+0x2E2 `, 1 B\.

BIOS help: Lane 14 Root port preset value for Gen3 Equalization\.

Factory value: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-root-port-preset-lane-15



**Gen3 Root Port Preset Lane 15** (menu PEG Gen3 Root Port Preset Value for each Lane), ` Setup+0x2E3 `, 1 B\.

BIOS help: Lane 15 Root port preset value for Gen3 Equalization\.

Factory value: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-root-port-preset-lane-2



**Gen3 Root Port Preset Lane 2** (menu PEG Gen3 Root Port Preset Value for each Lane), ` Setup+0x2D6 `, 1 B\.

BIOS help: Lane 2 Root port preset value for Gen3 Equalization\.

Factory value: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-root-port-preset-lane-3



**Gen3 Root Port Preset Lane 3** (menu PEG Gen3 Root Port Preset Value for each Lane), ` Setup+0x2D7 `, 1 B\.

BIOS help: Lane 3 Root port preset value for Gen3 Equalization\.

Factory value: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-root-port-preset-lane-4



**Gen3 Root Port Preset Lane 4** (menu PEG Gen3 Root Port Preset Value for each Lane), ` Setup+0x2D8 `, 1 B\.

BIOS help: Lane 4 Root port preset value for Gen3 Equalization\.

Factory value: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-root-port-preset-lane-5



**Gen3 Root Port Preset Lane 5** (menu PEG Gen3 Root Port Preset Value for each Lane), ` Setup+0x2D9 `, 1 B\.

BIOS help: Lane 5 Root port preset value for Gen3 Equalization\.

Factory value: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-root-port-preset-lane-6



**Gen3 Root Port Preset Lane 6** (menu PEG Gen3 Root Port Preset Value for each Lane), ` Setup+0x2DA `, 1 B\.

BIOS help: Lane 6 Root port preset value for Gen3 Equalization\.

Factory value: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-root-port-preset-lane-7



**Gen3 Root Port Preset Lane 7** (menu PEG Gen3 Root Port Preset Value for each Lane), ` Setup+0x2DB `, 1 B\.

BIOS help: Lane 7 Root port preset value for Gen3 Equalization\.

Factory value: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-root-port-preset-lane-8



**Gen3 Root Port Preset Lane 8** (menu PEG Gen3 Root Port Preset Value for each Lane), ` Setup+0x2DC `, 1 B\.

BIOS help: Lane 8 Root port preset value for Gen3 Equalization\.

Factory value: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gen3-root-port-preset-lane-9



**Gen3 Root Port Preset Lane 9** (menu PEG Gen3 Root Port Preset Value for each Lane), ` Setup+0x2DD `, 1 B\.

BIOS help: Lane 9 Root port preset value for Gen3 Equalization\.

Factory value: ` 8 `\.



*Type:*
null or integer between 1 and 11 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gfx-low-power-mode



**Gfx Low Power Mode** (menu Graphics Configuration), ` Setup+0x2B3 `, 1 B\.

BIOS help: This option is applicable for SFF only\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Wake from DeepSx by the assertion of GP27 pin\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable GPIO lockdown\.

Factory value: ` "Disabled" `\.

Values:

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

Current limit for the integrated graphics turbo\. (manual p\. 41)

BIOS help: Graphics turbo IMON current values supported (14-31)

Factory value: ` 31 `\.



*Type:*
null or integer between 14 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gt-overclocking-frequency



**GT OverClocking Frequency** (menu GT - Power Management Control), ` Setup+0x2AB `, 1 B\.

BIOS help: Overclocked RP0 Frequency (MLC Clk) in multiples of 50 MHz

Factory value: ` 22 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gt-overclocking-support



**GT OverClocking Support** (menu GT - Power Management Control), ` Setup+0x2AA `, 1 B\.

BIOS help: Enable or disable GT OverClocking Support

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Extra voltage needed above the original RP0 voltage - The unit is 1/256 volt

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.gtt-size



**GTT Size** (menu without title), ` Setup+0x2B7 `, 1 B\.

BIOS help: Select the GTT Size

Factory value: ` "2MB" `\.

Values:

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

The processor prefetches data from memory into the cache on its own\. (manual p\. 30)

BIOS help: Enable the Mid Level Cache (L2) streamer prefetcher\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hdd-unlock



**HDD Unlock** (menu Software Feature Mask Configuration), ` Setup+0x219 `, 1 B\.

BIOS help: If enabled, indicates that the HDD password unlock in the OS is enabled\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.high-precision-timer



**High Precision Timer** (menu without title), ` Setup+0x19C `, 1 B\.

BIOS help: Enable or Disable the High Precision Event Timer\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Factory value: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-budget-ch0-dimm1



**Hot Budget Ch0 Dimm1** (menu Memory Thermal Reporting), ` Setup+0x373 `, 1 B\.

BIOS help: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Factory value: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-budget-ch1-dimm0



**Hot Budget Ch1 Dimm0** (menu Memory Thermal Reporting), ` Setup+0x374 `, 1 B\.

BIOS help: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Factory value: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-budget-ch1-dimm1



**Hot Budget Ch1 Dimm1** (menu Memory Thermal Reporting), ` Setup+0x375 `, 1 B\.

BIOS help: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Factory value: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-plug-0x1e1



**Hot Plug** (menu SATA Configuration), ` Setup+0x1E1 `, 1 B\.

The port tells the OS it supports swapping disks while running (for a removable disk in a bay)\. (manual p\. 31)

BIOS help: Designates this port as Hot Pluggable\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-plug-0x1e2



**Hot Plug** (menu SATA Configuration), ` Setup+0x1E2 `, 1 B\.

The port tells the OS it supports swapping disks while running (for a removable disk in a bay)\. (manual p\. 31)

BIOS help: Designates this port as Hot Pluggable\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-plug-0x1e3



**Hot Plug** (menu SATA Configuration), ` Setup+0x1E3 `, 1 B\.

The port tells the OS it supports swapping disks while running (for a removable disk in a bay)\. (manual p\. 31)

BIOS help: Designates this port as Hot Pluggable\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-plug-0x1e4



**Hot Plug** (menu SATA Configuration), ` Setup+0x1E4 `, 1 B\.

The port tells the OS it supports swapping disks while running (for a removable disk in a bay)\. (manual p\. 31)

BIOS help: Designates this port as Hot Pluggable\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-plug-0x1e5



**Hot Plug** (menu SATA Configuration), ` Setup+0x1E5 `, 1 B\.

The port tells the OS it supports swapping disks while running (for a removable disk in a bay)\. (manual p\. 31)

BIOS help: Designates this port as Hot Pluggable\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-plug-0x1e6



**Hot Plug** (menu SATA Configuration), ` Setup+0x1E6 `, 1 B\.

The port tells the OS it supports swapping disks while running (for a removable disk in a bay)\. (manual p\. 31)

BIOS help: Designates this port as Hot Pluggable\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-plug-pci-express-root-port-1



**Hot Plug** (menu PCI Express Root Port 1), ` Setup+0x104 `, 1 B\.

Hot swapping of a card on PCIe root port 1\. (manual p\. 45)

BIOS help: Enable or disable PCI Express Hot Plug\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-plug-pci-express-root-port-2



**Hot Plug** (menu PCI Express Root Port 2), ` Setup+0x105 `, 1 B\.

Hot swapping of a card on PCIe root port 2\. (manual p\. 45)

BIOS help: Enable or disable PCI Express Hot Plug\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-plug-pci-express-root-port-3



**Hot Plug** (menu PCI Express Root Port 3), ` Setup+0x106 `, 1 B\.

Hot swapping of a card on PCIe root port 3\. (manual p\. 45)

BIOS help: Enable or disable PCI Express Hot Plug\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-plug-pci-express-root-port-4



**Hot Plug** (menu PCI Express Root Port 4), ` Setup+0x107 `, 1 B\.

Hot swapping of a card on PCIe root port 4\. (manual p\. 45)

BIOS help: Enable or disable PCI Express Hot Plug\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-plug-pci-express-root-port-5



**Hot Plug** (menu PCI Express Root Port 5), ` Setup+0x108 `, 1 B\.

Hot swapping of a card on PCIe root port 5\. (manual p\. 45)

BIOS help: Enable or disable PCI Express Hot Plug\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-plug-pci-express-root-port-6



**Hot Plug** (menu PCI Express Root Port 6), ` Setup+0x109 `, 1 B\.

Hot swapping of a card on PCIe root port 6\. (manual p\. 45)

BIOS help: Enable or disable PCI Express Hot Plug\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-plug-pci-express-root-port-7

**Hot Plug** (menu PCI Express Root Port 7), ` Setup+0x10A `, 1 B\.

Hot swapping of a card on PCIe root port 7\. (manual p\. 45)

BIOS help: Enable or disable PCI Express Hot Plug\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-plug-pci-express-root-port-8



**Hot Plug** (menu PCI Express Root Port 8), ` Setup+0x10B `, 1 B\.

Hot swapping of a card on PCIe root port 8\. (manual p\. 45)

BIOS help: Enable or disable PCI Express Hot Plug\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-thermal-trip-point-0x433



**Hot Thermal Trip Point** (menu DPTF Configuration), ` Setup+0x433 `, 1 B\.

BIOS help: This value controls the temperature of the ACPI Hot Thermal Trip Point\.

Factory value: ` "95 C" `\.

Values:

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

BIOS help: This value controls the temperature of the ACPI Hot Thermal Trip Point\.

Factory value: ` "95 C" `\.

Values:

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

BIOS help: This value controls the temperature of the ACPI Hot Thermal Trip Point\.

Factory value: ` "95 C" `\.

Values:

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

BIOS help: This value controls the temperature of the ACPI Hot Thermal Trip Point\.

Factory value: ` "95 C" `\.

Values:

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

BIOS help: This value controls the temperature of the ACPI Hot Thermal Trip Point\.

Factory value: ` "95 C" `\.

Values:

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

BIOS help: This value controls the temperature of the ACPI Hot Thermal Trip Point\.

Factory value: ` "95 C" `\.

Values:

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

BIOS help: This value controls the temperature of the ACPI Hot Thermal Trip Point\.

Factory value: ` "95 C" `\.

Values:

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

BIOS help: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Factory value: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-threshold-ch0-dimm1



**Hot Threshold Ch0 Dimm1** (menu Memory Thermal Reporting), ` Setup+0x36B `, 1 B\.

BIOS help: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Factory value: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-threshold-ch1-dimm0



**Hot Threshold Ch1 Dimm0** (menu Memory Thermal Reporting), ` Setup+0x36C `, 1 B\.

BIOS help: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Factory value: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hot-threshold-ch1-dimm1



**Hot Threshold Ch1 Dimm1** (menu Memory Thermal Reporting), ` Setup+0x36D `, 1 B\.

BIOS help: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Factory value: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.hybrid-hard-disk-support



**Hybrid Hard Disk Support** (menu Intel® Rapid Start Technology), ` Setup+0x3C0 `, 1 B\.

BIOS help: Hybrid Hard Disk Support

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Option to turn off the system charger hybrid mode on Slim River\.

Factory value: ` "Disabled" `\.

Values:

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

Intel Hyper-Threading: two threads per core\. (manual p\. 30)

BIOS help: Enabled for Windows XP and Linux (OS optimized for Hyper-Threading Technology) and Disabled for other OS (OS not optimized for Hyper-Threading Technology)\. When Disabled only one thread per enabled core is enabled\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.i2c0-controller-lpss-configuration



**I2C0 Controller** (menu LPSS Configuration), ` Setup+0x243 `, 1 B\.

BIOS help: Enables/Disables the LPSS Controller

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Delay in _PS0 I2C0 Controller after VR Ramp delay has elapsed\.

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 1000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.i2c0-sensor-hub



**I2C0 Sensor Hub** (menu Platform Misc Configuration), ` Setup+0x41A `, 1 B\.

BIOS help: Enable RTD3 support for I2C0 Sensor Hub

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enables/Disables the LPSS Controller

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Delay in _PS0 I2C1 Controller after VR Ramp delay has elapsed\.

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 1000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.icc-locks-after-eop



**ICC Locks After EOP** (menu Enabled), ` Setup+0x495 `, 1 B\.

BIOS help: Lock ICC register After EOP\.

Factory value: ` "All UnLocked" `\.

Values:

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

BIOS help: Choose clock profile

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 7 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.idle-energy-ch0dimm0



**Idle Energy Ch0Dimm0** (menu Dram Power Meter), ` Setup+0x377 `, 1 B\.

BIOS help: Idle Energy Consumed for 1 clk w/dimm idle/cke on, range\[63;0]\.

Factory value: ` 10 `\.



*Type:*
null or integer between 0 and 63 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.idle-energy-ch0dimm1



**Idle Energy Ch0Dimm1** (menu Dram Power Meter), ` Setup+0x376 `, 1 B\.

BIOS help: Idle Energy Consumed for 1 clk w/dimm idle/cke on, range\[63;0]\.

Factory value: ` 10 `\.



*Type:*
null or integer between 0 and 63 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.idle-energy-ch1dimm0



**Idle Energy Ch1Dimm0** (menu Dram Power Meter), ` Setup+0x381 `, 1 B\.

BIOS help: Idle Energy Consumed for 1 clk w/dimm idle/cke on, range\[63;0]\.

Factory value: ` 10 `\.



*Type:*
null or integer between 0 and 63 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.idle-energy-ch1dimm1



**Idle Energy Ch1Dimm1** (menu Dram Power Meter), ` Setup+0x380 `, 1 B\.

BIOS help: Idle Energy Consumed for 1 clk w/dimm idle/cke on, range\[63;0]\.

Factory value: ` 10 `\.



*Type:*
null or integer between 0 and 63 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.igfx-fource-disable-support



**IGfx Fource Disable Support** (menu without title), ` Setup+0x2A7 `, 1 B\.

BIOS help: Enable/Disable IGfx Fource Disable Support\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.igpu-digital-port-b-mode



**iGPU Digital Port B Mode** (menu without title), ` Setup+0x325 `, 1 B\.

BIOS help: Select mode for iGPU Digital Port B\.

Factory value: ` "Port is fully muxed with dGPU" `\.

Values:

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



**iGPU Digital Port C Mode** (menu without title), ` Setup+0x326 `, 1 B\.

BIOS help: Select mode for iGPU Digital Port C\.

Factory value: ` "Port is fully muxed with dGPU" `\.

Values:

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



**iGPU Digital Port D Mode** (menu without title), ` Setup+0x327 `, 1 B\.

BIOS help: Select mode for iGPU Digital Port D\.

Factory value: ` "Port is fully muxed with dGPU" `\.

Values:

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



**iGPU Port Configuration** (menu without title), ` Setup+0x322 `, 1 B\.

BIOS help: Select to enable or disable iGPU ports

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Info Error Message Support Enabled/Disabled

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: BIOS reaction on INT19 trapping by Option ROM: IMMEDIATE - execute the trap right away; POSTPONED - execute the trap during legacy boot\.

Factory value: ` "Immediate" `\.

Values:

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

BIOS help: Enables/Disables the Intel BlueTooth

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enables/Disables the Intel BlueTooth

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable/Disable Intel® AT in BIOS for testing only\.

Factory value: ` "Disabled" `\.

Values:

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

Intel Rapid Start: after a while in S3 moves the RAM content to an SSD partition and powers off\. Needs a special partition\. (manual p\. 32)

BIOS help: Enable or disable Intel® Rapid Start Technology\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.intel-rapid-recovery-technology



**Intel Rapid Recovery Technology** (menu Software Feature Mask Configuration), ` Setup+0x217 `, 1 B\.

BIOS help: Enable or disable Intel Rapid Recovery Technology\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enables or Disables Intel® TXT(LT) support\.

Factory value: ` "Disabled" `\.

Values:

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

Intel VT-x hardware virtualization (needed for KVM and the like)\. (manual p\. 30)

BIOS help: When enabled, a VMM can utilize the additional hardware capabilities provided by Vanderpool Technology

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.internal-graphics



**Internal Graphics** (menu Graphics Configuration), ` Setup+0x323 `, 1 B\.

Integrated Intel HD graphics\. (manual p\. 41)

BIOS help: Keep IGD enabled based on the setup options\.

Factory value: ` "Auto" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on
 - ` "Auto" ` = 2: depending on whether another card is present



*Type:*
null or one of “Disabled”, “Enabled”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.io-voltage-select-0x24c



**IO Voltage Select** (menu LPSS Configuration), ` Setup+0x24C `, 1 B\.

BIOS help: Select 1\.8v or 3\.3v for the controller\.

Factory value: ` "1.8V" `\.

Values:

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

BIOS help: Select 1\.8v or 3\.3v for the controller\.

Factory value: ` "3.3V" `\.

Values:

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

BIOS help: VR IOUT OFFSET configuration, range 0 ~ 625

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 625 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.iout-offset-sign



**IOUT OFFSET Sign** (menu CPU Configuration), ` Setup+0x072 `, 1 B\.

BIOS help: 0 positive offset\. 1 negative offset\.

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 1 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.iout-slope



**IOUT SLOPE** (menu CPU Configuration), ` Setup+0x070 `, 2 B\.

BIOS help: VR IOUT SLOPE configuration, range 0 ~ 1023

Factory value: ` 512 `\.



*Type:*
null or integer between 0 and 1023 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.irrt-only-on-esata



**IRRT Only on eSATA** (menu Software Feature Mask Configuration), ` Setup+0x21B `, 1 B\.

BIOS help: If enabled, then only IRRT volumes can span internal and eSATA drives\. If disabled, then any RAID volume can span internal and eSATA drives\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable/Disable ISCT Notification Control

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Software/Hardware ISCT RF Kill Switch Type

Factory value: ` "Software" `\.

Values:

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

BIOS help: Enable/Disable ISCT Support

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: EC Timer/RTC Timer ISCT Timer Selection

Factory value: ` "EC Timer" `\.

Values:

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

BIOS help: Enable/Disable ISCT WLAN Power Control

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable/Disable ISCT WWAN Power Control

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: PCI Express L1 Substates settings\.

Factory value: ` "L1.1 & L1.2" `\.

Values:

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

BIOS help: PCI Express L1 Substates settings\.

Factory value: ` "L1.1 & L1.2" `\.

Values:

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

BIOS help: PCI Express L1 Substates settings\.

Factory value: ` "L1.1 & L1.2" `\.

Values:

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

BIOS help: PCI Express L1 Substates settings\.

Factory value: ` "L1.1 & L1.2" `\.

Values:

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

BIOS help: PCI Express L1 Substates settings\.

Factory value: ` "L1.1 & L1.2" `\.

Values:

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

BIOS help: PCI Express L1 Substates settings\.

Factory value: ` "L1.1 & L1.2" `\.

Values:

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

BIOS help: PCI Express L1 Substates settings\.

Factory value: ` "L1.1 & L1.2" `\.

Values:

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

BIOS help: PCI Express L1 Substates settings\.

Factory value: ` "L1.1 & L1.2" `\.

Values:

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

BIOS help: Enable/Disable LakeTiny for C state configuration

Factory value: ` "Disabled" `\.

Values:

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

Network controller LAN1 (Intel I218)\. (manual p\. 44)

BIOS help: Enable or disable LAN1\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.lan1-pxe-rom



**LAN1 PXE Rom** (menu PCH-IO Configuration), ` Setup+0x07F `, 1 B\.

PXE boot ROM for LAN1 (network boot)\. (manual p\. 44)

BIOS help: Enable or disable LAN1 PXE Rom\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.lan2-controller



**LAN2 Controller** (menu PCH-IO Configuration), ` Setup+0x09F `, 1 B\.

Network controller LAN2 (Intel I210)\. (manual p\. 44)

BIOS help: Enable or disable LAN2\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.lan2-pxe-rom



**LAN2 PXE Rom** (menu PCH-IO Configuration), ` Setup+0x083 `, 1 B\.

PXE boot ROM for LAN2 (network boot)\. (manual p\. 44)

BIOS help: Enable or disable LAN2 PXE Rom\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.launch-csm



**Launch CSM** (menu CSM parameters), ` Setup+0x468 `, 1 B\.

CSM compatibility module for booting legacy OSes and ROMs\. (manual p\. 48)

BIOS help: This option controls if CSM will be launched

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.launch-pxe-oprom-policy



**Launch PXE OpROM policy** (menu CSM parameters), ` Setup+0x46A `, 1 B\.

Which network boot ROM is run\.

BIOS help: Controls the execution of UEFI and Legacy PXE OpROM

Factory value: ` "Legacy only" `\.

Values:

 - ` "Do not launch" ` = 0: none
 - ` "UEFI only" ` = 1: UEFI only
 - ` "Legacy only" ` = 2: legacy only



*Type:*
null or one of “Do not launch”, “UEFI only”, “Legacy only”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.launch-storage-oprom-policy



**Launch Storage OpROM policy** (menu CSM parameters), ` Setup+0x46B `, 1 B\.

Which disk controller ROM is run\.

BIOS help: Controls the execution of UEFI and Legacy Storage OpROM

Factory value: ` "Legacy only" `\.

Values:

 - ` "Do not launch" ` = 0: none
 - ` "UEFI only" ` = 1: UEFI only
 - ` "Legacy only" ` = 2: legacy only



*Type:*
null or one of “Do not launch”, “UEFI only”, “Legacy only”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.launch-video-oprom-policy



**Launch Video OpROM policy** (menu CSM parameters), ` Setup+0x46C `, 1 B\.

BIOS help: Controls the execution of UEFI and Legacy Video OpROM

Factory value: ` "Legacy only" `\.

Values:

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

Resolution of the attached LVDS panel\. VBIOS Default = setting from the video BIOS\. (manual p\. 42)

BIOS help: Select LCD panel used by Internal Graphics Device by selecting the appropriate setup item\.

Factory value: ` "VBIOS Default" `\.

Values:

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

BIOS help: If enabled, indicates that the LED/SGPIO hardware is attached and ping to locate feature is enabled on the OS\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.legacy-os-redirection-resolution-0x485



**Legacy OS Redirection Resolution** (menu without title), ` Setup+0x485 `, 1 B\.

BIOS help: On Legacy OS, the Number of Rows and Columns supported redirection

Factory value: ` "80x24" `\.

Values:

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

BIOS help: On Legacy OS, the Number of Rows and Columns supported redirection

Factory value: ` "80x24" `\.

Values:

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

Handling of USB keyboard and disks in the BIOS and in DOS\. (manual p\. 35)

BIOS help: Enables Legacy USB support\. AUTO option disables legacy support if no USB devices are connected\. DISABLE option will keep USB devices available only for EFI applications\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Enabled" ` = 0: on
 - ` "Disabled" ` = 1: off; USB only for EFI applications
 - ` "Auto" ` = 2: turns off when no USB device is present



*Type:*
null or one of “Enabled”, “Disabled”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.limit-cpuid-maximum



**Limit CPUID Maximum** (menu CPU Configuration), ` Setup+0x038 `, 1 B\.

Caps the highest CPUID value for old OSes (e\.g\. Windows NT)\. Turn off for modern OSes\. (manual p\. 30)

BIOS help: Disabled for Windows XP

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.link-training-retry



**Link Training Retry** (menu PCI Express Settings), ` Setup+0x00C `, 1 B\.

How many times the BIOS retries training a link that failed\. (manual p\. 26)

BIOS help: Defines number of Retry Attempts software will take to retrain the link if previous training attempt was unsuccessful\.

Factory value: ` "5" `\.

Values:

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

How long (microseconds) the BIOS waits before checking whether the link has trained\. (manual p\. 26)

BIOS help: Defines number of Microseconds software will wait before polling ‘Link Training’ bit in Link Status register\. Value range from 10 to 10000 uS\.

Factory value: ` 100 `\.



*Type:*
null or integer between 10 and 10000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.lock-legacy-resources



**Lock Legacy Resources** (menu ACPI Settings), ` Setup+0x014 `, 1 B\.

Locks the resources (IO/IRQ) of legacy devices so the OS does not move them\. (manual p\. 27)

BIOS help: Enables or Disables Lock of Legacy Resources

Factory value: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.lock-thermal-management-registers



**Lock Thermal Management Registers** (menu Memory Thermal Reporting), ` Setup+0x356 `, 1 B\.

BIOS help: Enable or disable Lock several PCU registers related to DDR power Thermal Management\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Select lower power idle constraint: None, Ports or Controller

Factory value: ` "No Constraint" `\.

Values:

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

BIOS help: When enabled, MC uses MR4 to read LPDDR thermal sensors\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable/Disable Intel Low Power Mode

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Configure all LPSS Controllers in PCI or ACPI Mode

Factory value: ` "PCI Mode" `\.

Values:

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

BIOS help: Configure all LPSS Controllers in PCI or ACPI Mode

Factory value: ` "PCI Mode" `\.

Values:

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

LVDS output (optional panel)\. (manual p\. 42)

BIOS help: Enable/Disable LVDS Support\.

Factory value: ` "No LVDS" `\.

Values:

 - ` "No LVDS" ` = 0: off
 - ` "LVDS" ` = 3: on



*Type:*
null or one of “No LVDS”, “LVDS”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.lvds-panel-type



**LVDS Panel Type** (menu LCD Control), ` Setup+0x033 `, 1 B\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Maximum Value of TOLUD\. Dynamic assignment would adjust TOLUD automatically based on largest MMIO length of installed graphic controller

Factory value: ` "Dynamic" `\.

Values:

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

Largest size of the data part of a PCIe packet\. Auto = per device capabilities\. (manual p\. 26)

BIOS help: Set Maximum Payload of PCI Express Device or allow System BIOS to select the value\.

Factory value: ` "Auto" `\.

Values:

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

Largest size of a single PCIe read request\. Auto = per device\. (manual p\. 26)

BIOS help: Set Maximum Read Request Size of PCI Express Device or allow System BIOS to select the value\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Enable or disable capacity to lock or not MC registers\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable/Disable MDES BIOS Status Code\.

Factory value: ` "Disabled" `\.

Values:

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

Allows rewriting the Intel ME firmware (needed to update it)\. (manual p\. 34)

BIOS help: Enable/Disable Me FW Image Re-Flash function\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.me-smbus-thermal-reporting



**ME SMBus Thermal Reporting** (menu without title), ` Setup+0x233 `, 1 B\.

BIOS help: Enable or disable ME SMBus Thermal Reporting Configuration

Factory value: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.mebx-type



**MEBx Type** (menu PCH-FW Configuration), ` Setup+0x3C8 `, 1 B\.

BIOS help: MEBx Type

Factory value: ` "None" `\.

Values:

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

BIOS help: Enable/Disable Memory Thermal Device\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Maximum Memory Frequency Selections in Mhz\.

Factory value: ` "1333" `\.

Values:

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

BIOS help: Maximum Memory Frequency Selections in Mhz\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Enable or disable memory remap above 4G\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable or disable Memory Scrambler support\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable or disable Memory Thermal Management\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: MiniCard SATA Port3\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable MRC fast boot\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Mass storage device emulation type\. ‘AUTO’ enumerates devices according to their media format\. Optical drives are emulated as ‘CDROM’, drives with no media will be emulated according to a drive type\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: On enable, Vista will control the ASPM support for the device\. If disabled, the BIOS will\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: PCI Express Native Support Enable/Disable\. This feature is only available in Vista\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: If Disabled, NetWork Stack Driver will be skipped\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-frequency-10khz-iccadvancedsetupdatavar-0x000



**New frequency \[10kHz]** (menu without title), ` IccAdvancedSetupDataVar+0x000 `, 2 B\.

BIOS help: Requested frequency in 10kHz increments\. Frequency is automatically rounded down to nearest valid value\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Factory value: not given\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-frequency-10khz-iccadvancedsetupdatavar-0x002



**New frequency \[10kHz]** (menu without title), ` IccAdvancedSetupDataVar+0x002 `, 2 B\.

BIOS help: Requested frequency in 10kHz increments\. Frequency is automatically rounded down to nearest valid value\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Factory value: not given\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-frequency-10khz-iccadvancedsetupdatavar-0x004



**New frequency \[10kHz]** (menu without title), ` IccAdvancedSetupDataVar+0x004 `, 2 B\.

BIOS help: Requested frequency in 10kHz increments\. Frequency is automatically rounded down to nearest valid value\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Factory value: not given\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-frequency-10khz-iccadvancedsetupdatavar-0x006



**New frequency \[10kHz]** (menu without title), ` IccAdvancedSetupDataVar+0x006 `, 2 B\.

BIOS help: Requested frequency in 10kHz increments\. Frequency is automatically rounded down to nearest valid value\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Factory value: not given\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-frequency-10khz-iccadvancedsetupdatavar-0x008



**New frequency \[10kHz]** (menu without title), ` IccAdvancedSetupDataVar+0x008 `, 2 B\.

BIOS help: Requested frequency in 10kHz increments\. Frequency is automatically rounded down to nearest valid value\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Factory value: not given\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-frequency-10khz-iccadvancedsetupdatavar-0x00a



**New frequency \[10kHz]** (menu without title), ` IccAdvancedSetupDataVar+0x00A `, 2 B\.

BIOS help: Requested frequency in 10kHz increments\. Frequency is automatically rounded down to nearest valid value\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Factory value: not given\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-frequency-10khz-iccadvancedsetupdatavar-0x00c



**New frequency \[10kHz]** (menu without title), ` IccAdvancedSetupDataVar+0x00C `, 2 B\.

BIOS help: Requested frequency in 10kHz increments\. Frequency is automatically rounded down to nearest valid value\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Factory value: not given\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-frequency-10khz-iccadvancedsetupdatavar-0x00e



**New frequency \[10kHz]** (menu without title), ` IccAdvancedSetupDataVar+0x00E `, 2 B\.

BIOS help: Requested frequency in 10kHz increments\. Frequency is automatically rounded down to nearest valid value\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Factory value: not given\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-ssc-mode-iccadvancedsetupdatavar-0x010



**New SSC Mode:** (menu without title), ` IccAdvancedSetupDataVar+0x010 `, 1 B\.

BIOS help: Requested SSC mode\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Factory value: ` "down" `\.

Values:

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



**New SSC Mode:** (menu without title), ` IccAdvancedSetupDataVar+0x011 `, 1 B\.

BIOS help: Requested SSC mode\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Factory value: ` "down" `\.

Values:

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



**New SSC Mode:** (menu without title), ` IccAdvancedSetupDataVar+0x012 `, 1 B\.

BIOS help: Requested SSC mode\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Factory value: ` "down" `\.

Values:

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



**New SSC Mode:** (menu without title), ` IccAdvancedSetupDataVar+0x013 `, 1 B\.

BIOS help: Requested SSC mode\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Factory value: ` "down" `\.

Values:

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



**New SSC Mode:** (menu without title), ` IccAdvancedSetupDataVar+0x014 `, 1 B\.

BIOS help: Requested SSC mode\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Factory value: ` "down" `\.

Values:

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



**New SSC Mode:** (menu without title), ` IccAdvancedSetupDataVar+0x015 `, 1 B\.

BIOS help: Requested SSC mode\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Factory value: ` "down" `\.

Values:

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



**New SSC Mode:** (menu without title), ` IccAdvancedSetupDataVar+0x016 `, 1 B\.

BIOS help: Requested SSC mode\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Factory value: ` "down" `\.

Values:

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



**New SSC Mode:** (menu without title), ` IccAdvancedSetupDataVar+0x017 `, 1 B\.

BIOS help: Requested SSC mode\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Factory value: ` "down" `\.

Values:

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



**New SSC spread percent \[0\.01%]** (menu without title), ` IccAdvancedSetupDataVar+0x018 `, 2 B\.

BIOS help: Requested SSC percent in 0\.01% increments\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Factory value: not given\.



*Type:*
null or integer between 0 and 999 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-ssc-spread-percent-0-01-iccadvancedsetupdatavar-0x01a



**New SSC spread percent \[0\.01%]** (menu without title), ` IccAdvancedSetupDataVar+0x01A `, 2 B\.

BIOS help: Requested SSC percent in 0\.01% increments\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Factory value: not given\.



*Type:*
null or integer between 0 and 999 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-ssc-spread-percent-0-01-iccadvancedsetupdatavar-0x01c



**New SSC spread percent \[0\.01%]** (menu without title), ` IccAdvancedSetupDataVar+0x01C `, 2 B\.

BIOS help: Requested SSC percent in 0\.01% increments\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Factory value: not given\.



*Type:*
null or integer between 0 and 999 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-ssc-spread-percent-0-01-iccadvancedsetupdatavar-0x01e



**New SSC spread percent \[0\.01%]** (menu without title), ` IccAdvancedSetupDataVar+0x01E `, 2 B\.

BIOS help: Requested SSC percent in 0\.01% increments\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Factory value: not given\.



*Type:*
null or integer between 0 and 999 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-ssc-spread-percent-0-01-iccadvancedsetupdatavar-0x020



**New SSC spread percent \[0\.01%]** (menu without title), ` IccAdvancedSetupDataVar+0x020 `, 2 B\.

BIOS help: Requested SSC percent in 0\.01% increments\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Factory value: not given\.



*Type:*
null or integer between 0 and 999 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-ssc-spread-percent-0-01-iccadvancedsetupdatavar-0x022



**New SSC spread percent \[0\.01%]** (menu without title), ` IccAdvancedSetupDataVar+0x022 `, 2 B\.

BIOS help: Requested SSC percent in 0\.01% increments\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Factory value: not given\.



*Type:*
null or integer between 0 and 999 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-ssc-spread-percent-0-01-iccadvancedsetupdatavar-0x024



**New SSC spread percent \[0\.01%]** (menu without title), ` IccAdvancedSetupDataVar+0x024 `, 2 B\.

BIOS help: Requested SSC percent in 0\.01% increments\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Factory value: not given\.



*Type:*
null or integer between 0 and 999 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.new-ssc-spread-percent-0-01-iccadvancedsetupdatavar-0x026



**New SSC spread percent \[0\.01%]** (menu without title), ` IccAdvancedSetupDataVar+0x026 `, 2 B\.

BIOS help: Requested SSC percent in 0\.01% increments\. Changes will not be applied unless ‘Accept changes’ is pressed\.

Factory value: not given\.



*Type:*
null or integer between 0 and 999 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.nfc-device



**NFC Device** (menu PCH-IO Configuration), ` Setup+0x29F `, 1 B\.

BIOS help: Select NFC

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Device Non-Fatal Error Reporting\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Device Non-Fatal Error Reporting\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Device Non-Fatal Error Reporting\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Device Non-Fatal Error Reporting\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Device Non-Fatal Error Reporting\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Device Non-Fatal Error Reporting\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Device Non-Fatal Error Reporting\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Device Non-Fatal Error Reporting\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: NMode Support Option\.

Factory value: ` "Auto" `\.

Values:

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

Allows transactions that skip the CPU cache coherence check\. (manual p\. 26)

BIOS help: Enables or Disables PCI Express Device No Snoop option\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-multiplier-pci-express-root-port-1



**Non Snoop Latency Multiplier** (menu PCI Express Root Port 1), ` Setup+0x14C `, 1 B\.

BIOS help: Non Snoop Latency Multiplier for PCH PCIE\.

Factory value: ` "1024 ns" `\.

Values:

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

BIOS help: Non Snoop Latency Multiplier for PCH PCIE\.

Factory value: ` "1024 ns" `\.

Values:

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

BIOS help: Non Snoop Latency Multiplier for PCH PCIE\.

Factory value: ` "1024 ns" `\.

Values:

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

BIOS help: Non Snoop Latency Multiplier for PCH PCIE\.

Factory value: ` "1024 ns" `\.

Values:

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

BIOS help: Non Snoop Latency Multiplier for PCH PCIE\.

Factory value: ` "1024 ns" `\.

Values:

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

BIOS help: Non Snoop Latency Multiplier for PCH PCIE\.

Factory value: ` "1024 ns" `\.

Values:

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

BIOS help: Non Snoop Latency Multiplier for PCH PCIE\.

Factory value: ` "1024 ns" `\.

Values:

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

BIOS help: Non Snoop Latency Multiplier for PCH PCIE\.

Factory value: ` "1024 ns" `\.

Values:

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

BIOS help: Non Snoop Latency Ocerride for PCH PCIE\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Non Snoop Latency Ocerride for PCH PCIE\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Non Snoop Latency Ocerride for PCH PCIE\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Non Snoop Latency Ocerride for PCH PCIE\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Non Snoop Latency Ocerride for PCH PCIE\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Non Snoop Latency Ocerride for PCH PCIE\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Non Snoop Latency Ocerride for PCH PCIE\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Non Snoop Latency Ocerride for PCH PCIE\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Non Snoop Latency Value for PCH PCIE\.

Factory value: ` 60 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-value-pci-express-root-port-2



**Non Snoop Latency Value** (menu PCI Express Root Port 2), ` Setup+0x155 `, 1 B\.

BIOS help: Non Snoop Latency Value for PCH PCIE\.

Factory value: ` 60 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-value-pci-express-root-port-3



**Non Snoop Latency Value** (menu PCI Express Root Port 3), ` Setup+0x156 `, 1 B\.

BIOS help: Non Snoop Latency Value for PCH PCIE\.

Factory value: ` 60 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-value-pci-express-root-port-4



**Non Snoop Latency Value** (menu PCI Express Root Port 4), ` Setup+0x157 `, 1 B\.

BIOS help: Non Snoop Latency Value for PCH PCIE\.

Factory value: ` 60 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-value-pci-express-root-port-5



**Non Snoop Latency Value** (menu PCI Express Root Port 5), ` Setup+0x158 `, 1 B\.

BIOS help: Non Snoop Latency Value for PCH PCIE\.

Factory value: ` 60 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-value-pci-express-root-port-6



**Non Snoop Latency Value** (menu PCI Express Root Port 6), ` Setup+0x159 `, 1 B\.

BIOS help: Non Snoop Latency Value for PCH PCIE\.

Factory value: ` 60 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-value-pci-express-root-port-7



**Non Snoop Latency Value** (menu PCI Express Root Port 7), ` Setup+0x15A `, 1 B\.

BIOS help: Non Snoop Latency Value for PCH PCIE\.

Factory value: ` 60 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.non-snoop-latency-value-pci-express-root-port-8



**Non Snoop Latency Value** (menu PCI Express Root Port 8), ` Setup+0x15B `, 1 B\.

BIOS help: Non Snoop Latency Value for PCH PCIE\.

Factory value: ` 60 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ntrig-digitizer-touch-panel



**NTRIG Digitizer Touch Panel** (menu LPSS Configuration), ` Setup+0x254 `, 1 B\.

BIOS help: Enables/Disables the NTRIG Digitizer Touch Panel

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable: OLTM pcode algorithm will be used\. Note: CLTM will preceed OLTM\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Set display mode for Option ROM

Factory value: ` "Force BIOS" `\.

Values:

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

BIOS help: If enabled, then the OROM UI is shown\. Otherwise, no OROM banner or information will be displayed if all disks and RAID volumes are Normal\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: If enabled, indicates the delay of the OROM UI Splash Screen in a normal status\.

Factory value: ` "2 Seconds" `\.

Values:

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

AMT watchdog limit for the OS start\. (manual p\. 34)

BIOS help: Set OS watchdog timer\.

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.other-pci-device-rom-priority



**Other PCI device ROM priority** (menu CSM parameters), ` Setup+0x46D `, 1 B\.

BIOS help: For PCI devices other than Network, Mass storage or Video defines which OpROM to launch

Factory value: ` "UEFI OpROM" `\.

Values:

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

BIOS help: Microsoft Windows Emergency Management Services (EMS) allows for remote management of a Windows Server OS through a serial port\.

Factory value: ` "COM0" `\.

Values:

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

BIOS help: Output Interface

Factory value: ` "Unknown Device" `\.

Values:

 - ` "Unknown Device" ` = 0



*Type:*
null or value “Unknown Device” (singular enum)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.overclocking-lock



**Overclocking lock** (menu CPU Configuration), ` Setup+0x037 `, 1 B\.

BIOS help: FLEX_RATIO(194) MSR

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Set _PPC and send ACPI notification\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Select the LFP Panel Color Depth

Factory value: ` "18 Bit" `\.

Values:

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

Power of the display panel (eDP/LVDS) controlled by the graphics\. (manual p\. 41)

BIOS help: Enable/Disable forcing of Panel Power in the BIOS\.

Factory value: ` "VBIOS Default" `\.

Values:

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

BIOS help: Select the LCD panel scaling option used by the Internal Graphics Device\.

Factory value: ` "Auto" `\.

Values:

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

**Parity** (menu without title), ` Setup+0x473 `, 1 B\.

BIOS help: A parity bit can be sent with the data bits to detect some transmission errors\. Even: parity bit is 0 if the num of 1’s in the data bits is even\. Odd: parity bit is 0 if num of 1’s in the data bits is odd\.  Mark: parity bit is always 1\. Space: Parity bit is always 0\. Mark and Space Parity do not allow for error detection\. They can be used as an additional data bit\.

Factory value: ` "None" `\.

Values:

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

BIOS help: A parity bit can be sent with the data bits to detect some transmission errors\. Even: parity bit is 0 if the num of 1’s in the data bits is even\. Odd: parity bit is 0 if num of 1’s in the data bits is odd\.  Mark: parity bit is always 1\. Space: Parity bit is always 0\. Mark and Space Parity do not allow for error detection\. They can be used as an additional data bit\.

Factory value: ` "None" `\.

Values:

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

BIOS help: Enable/Disable Passive Policy\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: This value sets the TC1 value for the ACPI Passive Cooling Formula\. Range 1 - 16

Factory value: ` 1 `\.



*Type:*
null or integer between 1 and 16 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.passive-tc2-value



**Passive TC2 Value** (menu Platform Thermal Configuration), ` Setup+0x227 `, 1 B\.

BIOS help: This value value sets the TC2 value for the ACPI Passive Cooling Formula\. Range 1 - 16

Factory value: ` 5 `\.



*Type:*
null or integer between 1 and 16 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.passive-thermal-trip-point-0x431



**Passive Thermal Trip Point** (menu DPTF Configuration), ` Setup+0x431 `, 1 B\.

BIOS help: This value controls the temperature of the ACPI Passive Thermal Trip Point\.

Factory value: ` "79 C" `\.

Values:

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

BIOS help: This value controls the temperature of the ACPI Passive Thermal Trip Point\.

Factory value: ` "79 C" `\.

Values:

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

BIOS help: This value controls the temperature of the ACPI Passive Thermal Trip Point\.

Factory value: ` "71 C" `\.

Values:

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

BIOS help: This value controls the temperature of the ACPI Passive Thermal Trip Point\.

Factory value: ` "71 C" `\.

Values:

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

BIOS help: This value controls the temperature of the ACPI Passive Thermal Trip Point\.

Factory value: ` "71 C" `\.

Values:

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

BIOS help: This value controls the temperature of the ACPI Passive Thermal Trip Point\.

Factory value: ` "71 C" `\.

Values:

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

BIOS help: This value controls the temperature of the ACPI Passive Thermal Trip Point\.

Factory value: ` "71 C" `\.

Values:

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

BIOS help: This value controls the temperature of the ACPI Passive Trip Point - the point in which the OS will begin throttling the processor\.

Factory value: ` "95 C" `\.

Values:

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

BIOS help: This item sets the TSP value for the ACPI Passive Cooling Formula\.  It represents in tenths of a second how often the OS will read the temperature when passive cooling is enabled\. Range 2 - 32

Factory value: ` 10 `\.



*Type:*
null or integer between 2 and 32 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pch-alert



**PCH Alert** (menu without title), ` Setup+0x22F `, 1 B\.

BIOS help: PCH Alert pin enable

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable the PCH Cross Throttling feature\.

Factory value: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pch-hot-level-select



**PCH Hot Level Select** (menu Platform Thermal Configuration), ` Setup+0x231 `, 1 B\.

BIOS help: PCHHOT\#: This signal is used to indicate a PCH temperature out of bounds condition to an external EC, when PCH temperature is greater than value programmed by BIOS\. An external pull-up resistor is required on this signal\.

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 127 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pch-temp-read



**PCH Temp Read** (menu without title), ` Setup+0x22D `, 1 B\.

BIOS help: PCH Temperature Read Enable

Factory value: true\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pch-thermal-device-dptf-configuration



**PCH Thermal Device** (menu DPTF Configuration), ` Setup+0x434 `, 1 B\.

BIOS help: Enable/Disable PCH Thermal Device\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable or disable PCH Thermal Device(D31:F6)

Factory value: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pci-express-clock-gating



**PCI Express Clock Gating** (menu PCI Express Configuration), ` Setup+0x098 `, 1 B\.

Stops the clock of unused PCIe root ports\. (manual p\. 45)

BIOS help: Enable or disable PCI Express Clock Gating for each root port\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pci-express-root-port-1



**PCI Express Root Port 1** (menu PCI Express Root Port 1), ` Setup+0x09C `, 1 B\.

Turns PCIe root port 1 on or off\. (manual p\. 45)

BIOS help: Enable or disable LAN2\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pci-express-root-port-2



**PCI Express Root Port 2** (menu PCI Express Root Port 2), ` Setup+0x09D `, 1 B\.

Turns PCIe root port 2 on or off\. (manual p\. 45)

BIOS help: Enable or disable LAN2\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pci-express-root-port-3



**PCI Express Root Port 3** (menu PCI Express Root Port 3), ` Setup+0x09E `, 1 B\.

Turns PCIe root port 3 on or off\. (manual p\. 45)

BIOS help: Enable or disable LAN2\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pci-express-root-port-5



**PCI Express Root Port 5** (menu PCI Express Root Port 5), ` Setup+0x0A0 `, 1 B\.

Turns PCIe root port 5 on or off\. (manual p\. 45)

BIOS help: Enable or disable LAN2\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pci-express-root-port-6



**PCI Express Root Port 6** (menu PCI Express Root Port 6), ` Setup+0x0A1 `, 1 B\.

Turns PCIe root port 6 on or off\. (manual p\. 45)

BIOS help: Enable or disable LAN2\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pci-express-root-port-7



**PCI Express Root Port 7** (menu PCI Express Root Port 7), ` Setup+0x0A2 `, 1 B\.

Turns PCIe root port 7 on or off\. (manual p\. 45)

BIOS help: Enable or disable LAN2\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pci-express-root-port-8



**PCI Express Root Port 8** (menu PCI Express Root Port 8), ` Setup+0x0A3 `, 1 B\.

Turns PCIe root port 8 on or off\. (manual p\. 45)

BIOS help: Enable or disable LAN2\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pci-latency-timer



**PCI Latency Timer** (menu PCI Subsystem Settings), ` Setup+0x001 `, 1 B\.

How many PCI bus clocks a device may hold the bus before it has to release it\. Higher = more throughput for one device, worse response for the others\. (manual p\. 25)

BIOS help: Value to be programmed into PCI Latency Timer Register\.

Factory value: ` "32 PCI Bus Clocks" `\.

Values:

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

BIOS help: The range of the setting is (0~15) This setting has to be specified basing on platform design and following the guideline\.

Factory value: ` 8 `\.



*Type:*
null or integer between 0 and 15 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-gen3-rxctlep-setting-1



**PCIe Gen3 RxCTLEp Setting 1** (menu PCIe Gen3 RxCTLEp Setting), ` Setup+0x305 `, 1 B\.

BIOS help: The range of the setting is (0~15) This setting has to be specified basing on platform design and following the guideline\.

Factory value: ` 8 `\.



*Type:*
null or integer between 0 and 15 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-gen3-rxctlep-setting-2



**PCIe Gen3 RxCTLEp Setting 2** (menu PCIe Gen3 RxCTLEp Setting), ` Setup+0x306 `, 1 B\.

BIOS help: The range of the setting is (0~15) This setting has to be specified basing on platform design and following the guideline\.

Factory value: ` 8 `\.



*Type:*
null or integer between 0 and 15 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-gen3-rxctlep-setting-3



**PCIe Gen3 RxCTLEp Setting 3** (menu PCIe Gen3 RxCTLEp Setting), ` Setup+0x307 `, 1 B\.

BIOS help: The range of the setting is (0~15) This setting has to be specified basing on platform design and following the guideline\.

Factory value: ` 8 `\.



*Type:*
null or integer between 0 and 15 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-gen3-rxctlep-setting-4



**PCIe Gen3 RxCTLEp Setting 4** (menu PCIe Gen3 RxCTLEp Setting), ` Setup+0x308 `, 1 B\.

BIOS help: The range of the setting is (0~15) This setting has to be specified basing on platform design and following the guideline\.

Factory value: ` 8 `\.



*Type:*
null or integer between 0 and 15 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-gen3-rxctlep-setting-5



**PCIe Gen3 RxCTLEp Setting 5** (menu PCIe Gen3 RxCTLEp Setting), ` Setup+0x309 `, 1 B\.

BIOS help: The range of the setting is (0~15) This setting has to be specified basing on platform design and following the guideline\.

Factory value: ` 8 `\.



*Type:*
null or integer between 0 and 15 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-gen3-rxctlep-setting-6



**PCIe Gen3 RxCTLEp Setting 6** (menu PCIe Gen3 RxCTLEp Setting), ` Setup+0x30A `, 1 B\.

BIOS help: The range of the setting is (0~15) This setting has to be specified basing on platform design and following the guideline\.

Factory value: ` 8 `\.



*Type:*
null or integer between 0 and 15 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-gen3-rxctlep-setting-7



**PCIe Gen3 RxCTLEp Setting 7** (menu PCIe Gen3 RxCTLEp Setting), ` Setup+0x30B `, 1 B\.

BIOS help: The range of the setting is (0~15) This setting has to be specified basing on platform design and following the guideline\.

Factory value: ` 8 `\.



*Type:*
null or integer between 0 and 15 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-ltr-lock-pci-express-root-port-1



**PCIE LTR Lock** (menu PCI Express Root Port 1), ` Setup+0x124 `, 1 B\.

BIOS help: PCIE LTR Configuration Lock\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: PCIE LTR Configuration Lock\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: PCIE LTR Configuration Lock\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: PCIE LTR Configuration Lock\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: PCIE LTR Configuration Lock\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: PCIE LTR Configuration Lock\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: PCIE LTR Configuration Lock\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: PCIE LTR Configuration Lock\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: PCIE Latency Reporting Enable/Disable\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: PCIE Latency Reporting Enable/Disable\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: PCIE Latency Reporting Enable/Disable\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: PCIE Latency Reporting Enable/Disable\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: PCIE Latency Reporting Enable/Disable\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: PCIE Latency Reporting Enable/Disable\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: PCIE Latency Reporting Enable/Disable\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: PCIE Latency Reporting Enable/Disable\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express PCI Express Root Port Function Swapping\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Delay after removing Core power

Factory value: ` 10 `\.



*Type:*
null or integer between 0 and 10 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-slot-device-power-on



**PCIE Slot Device Power-on** (menu Platform Misc Configuration), ` Setup+0x405 `, 1 B\.

BIOS help: Delay between applying core power and Deasserting PERST\#

Factory value: ` 100 `\.



*Type:*
null or integer between 0 and 100 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-speed-pci-express-root-port-1



**PCIe Speed** (menu PCI Express Root Port 1), ` Setup+0x10C `, 1 B\.

Link speed of PCIe root port 1\. (manual p\. 45)

BIOS help: Select PCI Express port speed\.

Factory value: ` "Auto" `\.

Values:

 - ` "Auto" ` = 0: highest possible
 - ` "Gen1" ` = 1: 2\.5 GT/s
 - ` "Gen2" ` = 2: 5 GT/s



*Type:*
null or one of “Auto”, “Gen1”, “Gen2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-speed-pci-express-root-port-2



**PCIe Speed** (menu PCI Express Root Port 2), ` Setup+0x10D `, 1 B\.

Link speed of PCIe root port 2\. (manual p\. 45)

BIOS help: Select PCI Express port speed\.

Factory value: ` "Auto" `\.

Values:

 - ` "Auto" ` = 0: highest possible
 - ` "Gen1" ` = 1: 2\.5 GT/s
 - ` "Gen2" ` = 2: 5 GT/s



*Type:*
null or one of “Auto”, “Gen1”, “Gen2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-speed-pci-express-root-port-3



**PCIe Speed** (menu PCI Express Root Port 3), ` Setup+0x10E `, 1 B\.

Link speed of PCIe root port 3\. (manual p\. 45)

BIOS help: Select PCI Express port speed\.

Factory value: ` "Auto" `\.

Values:

 - ` "Auto" ` = 0: highest possible
 - ` "Gen1" ` = 1: 2\.5 GT/s
 - ` "Gen2" ` = 2: 5 GT/s



*Type:*
null or one of “Auto”, “Gen1”, “Gen2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-speed-pci-express-root-port-4



**PCIe Speed** (menu PCI Express Root Port 4), ` Setup+0x10F `, 1 B\.

Link speed of PCIe root port 4\. (manual p\. 45)

BIOS help: Select PCI Express port speed\.

Factory value: ` "Auto" `\.

Values:

 - ` "Auto" ` = 0: highest possible
 - ` "Gen1" ` = 1: 2\.5 GT/s
 - ` "Gen2" ` = 2: 5 GT/s



*Type:*
null or one of “Auto”, “Gen1”, “Gen2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-speed-pci-express-root-port-5



**PCIe Speed** (menu PCI Express Root Port 5), ` Setup+0x110 `, 1 B\.

Link speed of PCIe root port 5\. (manual p\. 45)

BIOS help: Select PCI Express port speed\.

Factory value: ` "Auto" `\.

Values:

 - ` "Auto" ` = 0: highest possible
 - ` "Gen1" ` = 1: 2\.5 GT/s
 - ` "Gen2" ` = 2: 5 GT/s



*Type:*
null or one of “Auto”, “Gen1”, “Gen2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-speed-pci-express-root-port-6



**PCIe Speed** (menu PCI Express Root Port 6), ` Setup+0x111 `, 1 B\.

Link speed of PCIe root port 6\. (manual p\. 45)

BIOS help: Select PCI Express port speed\.

Factory value: ` "Auto" `\.

Values:

 - ` "Auto" ` = 0: highest possible
 - ` "Gen1" ` = 1: 2\.5 GT/s
 - ` "Gen2" ` = 2: 5 GT/s



*Type:*
null or one of “Auto”, “Gen1”, “Gen2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-speed-pci-express-root-port-7



**PCIe Speed** (menu PCI Express Root Port 7), ` Setup+0x112 `, 1 B\.

Link speed of PCIe root port 7\. (manual p\. 45)

BIOS help: Select PCI Express port speed\.

Factory value: ` "Auto" `\.

Values:

 - ` "Auto" ` = 0: highest possible
 - ` "Gen1" ` = 1: 2\.5 GT/s
 - ` "Gen2" ` = 2: 5 GT/s



*Type:*
null or one of “Auto”, “Gen1”, “Gen2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-speed-pci-express-root-port-8



**PCIe Speed** (menu PCI Express Root Port 8), ` Setup+0x113 `, 1 B\.

Link speed of PCIe root port 8\. (manual p\. 45)

BIOS help: Select PCI Express port speed\.

Factory value: ` "Auto" `\.

Values:

 - ` "Auto" ` = 0: highest possible
 - ` "Gen1" ` = 1: 2\.5 GT/s
 - ` "Gen2" ` = 2: 5 GT/s



*Type:*
null or one of “Auto”, “Gen1”, “Gen2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-usb-glitch-w-a



**PCIe-USB Glitch W/A** (menu PCI Express Configuration), ` Setup+0x097 `, 1 B\.

Workaround for faulty USB devices attached behind PCIe/PEG ports\. (manual p\. 45)

BIOS help: PCIe-USB Glitch W/A for bad USB device(s) connected behind PCIE/PEG Port\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pcie-wake



**PCIE Wake** (menu without title), ` Setup+0x082 `, 1 B\.

BIOS help: Enable or disable PCIe device to wake the system\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Wake from DeepSx by the assertion of PCIE\.

Factory value: ` "Disabled" `\.

Values:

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

PCIe devices may wake the machine from the off state S5\. (manual p\. 44)

BIOS help: Enable or disable PCIE to wake the system from S5\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.peci-access-method



**PECI Access Method** (menu Platform Misc Configuration), ` Setup+0x422 `, 1 B\.

BIOS help: PECI Access Method is Direct I/O or ACPI

Factory value: ` "Direct I/O" `\.

Values:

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

BIOS help: Enable or disable memory temperatures to be injected to the processor via PECI\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Perform PEG Gen3 Equalization steps

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: PEG Lane number for RxCEM Loopback mode (0~15)

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 15 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.peg-rxcem-loopback-mode



**PEG RxCEM LoopBack Mode** (menu NB PCIe Configuration), ` Setup+0x2D2 `, 1 B\.

BIOS help: Enabled/Disabled PEG RxCEM Loopback Mode

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Control ASPM support for the PEG Device\.  This has no effect if PEG is not the currently active device\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: PEG0:Configure the De-emphasis control on PEG

Factory value: ` "-3.5 dB" `\.

Values:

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

BIOS help: Configure PEG0 B0:D1:F0 Gen1-Gen3

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Control ASPM support for the PEG Device\.  This has no effect if PEG is not the currently active device\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: PEG1:Configure the De-emphasis control on PEG

Factory value: ` "-3.5 dB" `\.

Values:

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

BIOS help: Configure PEG1 B0:D1:F1 Gen1-Gen3

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Control ASPM support for the PEG Device\.  This has no effect if PEG is not the currently active device\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: PEG2:Configure the De-emphasis control on PEG

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Configure PEG2 B0:D1:F2 Gen1-Gen3

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Schedule an Operation for the Security Device\. NOTE: Your Computer will reboot during restart in order to change State of Security Device\.

Factory value: ` "None" `\.

Values:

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

BIOS help: RTD3 PEP device support\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: RTD3 PEP device support\.

Factory value: ` "Disabled" `\.

Values:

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

Whether a PCI parity error raises the PERR\# signal\. (manual p\. 25)

BIOS help: Enables or Disables PCI Device to Generate PERR\#\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.pet-progress



**PET Progress** (menu AMT Configuration), ` Setup+0x3DE `, 1 B\.

Whether PET events about boot progress are sent\. (manual p\. 34)

BIOS help: User can Enable/Disable PET Events progress to recieve PET events or not\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.platform-power-limit-lock



**Platform power limit lock** (menu CPU Configuration), ` Setup+0x079 `, 1 B\.

BIOS help: When enabled, PLATFORM_POWER_LIMIT MSR will be locked and a reset will be required to unlock the register\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express PME SCI\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express PME SCI\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express PME SCI\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express PME SCI\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express PME SCI\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express PME SCI\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express PME SCI\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express PME SCI\.

Factory value: ` "Enabled" `\.

Values:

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

Turns SATA port 0 on or off\. (manual p\. 31)

BIOS help: Enable or Disable SATA Port

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.port-1



**Port 1** (menu SATA Configuration), ` Setup+0x1DC `, 1 B\.

Turns SATA port 1 on or off\. (manual p\. 31)

BIOS help: Enable or Disable SATA Port

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.port-2



**Port 2** (menu SATA Configuration), ` Setup+0x1DD `, 1 B\.

Turns SATA port 2 on or off\. (manual p\. 31)

BIOS help: Enable or Disable SATA Port

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.port-3



**Port 3** (menu SATA Configuration), ` Setup+0x1DE `, 1 B\.

Turns SATA port 3 on or off\. (manual p\. 31)

BIOS help: Enable or Disable SATA Port

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.port-4

**Port 4** (menu SATA Configuration), ` Setup+0x1DF `, 1 B\.

Turns SATA port 4 on or off\. (manual p\. 31)

BIOS help: Enable or Disable SATA Port

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.port-5



**Port 5** (menu SATA Configuration), ` Setup+0x1E0 `, 1 B\.

Turns SATA port 5 on or off\. (manual p\. 31)

BIOS help: Enable or Disable SATA Port

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.port-80h-redirection



**Port 80h Redirection** (menu PCH-IO Configuration), ` Setup+0x19F `, 1 B\.

BIOS help: Control where the Port 80h cycles are sent\.

Factory value: ` "LPC Bus" `\.

Values:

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

BIOS help: Post Report Support Enabled/Disabled

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Power Down Mode Control\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Power Down Mode Control\.

Factory value: ` "PPD" `\.

Values:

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

BIOS help: Enable/Disable the Power participant\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable/Disable the Power Policy\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: PowerDown Energy Consumed w/dimm idle/cke off, range\[63;0]\.

Factory value: ` 6 `\.



*Type:*
null or integer between 0 and 63 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.powerdown-energy-ch0dimm1



**PowerDown Energy Ch0Dimm1** (menu Dram Power Meter), ` Setup+0x378 `, 1 B\.

BIOS help: PowerDown Energy Consumed w/dimm idle/cke off, range\[63;0]\.

Factory value: ` 6 `\.



*Type:*
null or integer between 0 and 63 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.powerdown-energy-ch1dimm0



**PowerDown Energy Ch1Dimm0** (menu Dram Power Meter), ` Setup+0x383 `, 1 B\.

BIOS help: PowerDown Energy Consumed w/dimm idle/cke off, range\[63;0]\.

Factory value: ` 6 `\.



*Type:*
null or integer between 0 and 63 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.powerdown-energy-ch1dimm1



**PowerDown Energy Ch1Dimm1** (menu Dram Power Meter), ` Setup+0x382 `, 1 B\.

BIOS help: PowerDown Energy Consumed w/dimm idle/cke off, range\[63;0]\.

Factory value: ` 6 `\.



*Type:*
null or integer between 0 and 63 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ppcc-step-size



**PPCC Step Size** (menu DPTF Configuration), ` Setup+0x452 `, 4 B\.

BIOS help: Step size for Turbo power Limit (RAPL) control\.

Factory value: ` "1.0 Watts" `\.

Values:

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



**Prefetchable Memory Alignment** (menu without title), ` Setup+0x18C `, 1 B\.

BIOS help: Prefetchable Memory Alignment (0 - 31 bits)

Factory value: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.prefetchable-memory-alignment-0x18d



**Prefetchable Memory Alignment** (menu without title), ` Setup+0x18D `, 1 B\.

BIOS help: Prefetchable Memory Alignment (0 - 31 bits)

Factory value: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.prefetchable-memory-alignment-0x18e



**Prefetchable Memory Alignment** (menu without title), ` Setup+0x18E `, 1 B\.

BIOS help: Prefetchable Memory Alignment (0 - 31 bits)

Factory value: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.prefetchable-memory-alignment-0x18f



**Prefetchable Memory Alignment** (menu without title), ` Setup+0x18F `, 1 B\.

BIOS help: Prefetchable Memory Alignment (0 - 31 bits)

Factory value: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.prefetchable-memory-alignment-0x190



**Prefetchable Memory Alignment** (menu without title), ` Setup+0x190 `, 1 B\.

BIOS help: Prefetchable Memory Alignment (0 - 31 bits)

Factory value: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.prefetchable-memory-alignment-0x191



**Prefetchable Memory Alignment** (menu without title), ` Setup+0x191 `, 1 B\.

BIOS help: Prefetchable Memory Alignment (0 - 31 bits)

Factory value: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.prefetchable-memory-alignment-0x192



**Prefetchable Memory Alignment** (menu without title), ` Setup+0x192 `, 1 B\.

BIOS help: Prefetchable Memory Alignment (0 - 31 bits)

Factory value: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.prefetchable-memory-alignment-0x193



**Prefetchable Memory Alignment** (menu without title), ` Setup+0x193 `, 1 B\.

BIOS help: Prefetchable Memory Alignment (0 - 31 bits)

Factory value: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.prefetchable-memory-pci-express-root-port-1



**Prefetchable Memory** (menu PCI Express Root Port 1), ` Setup+0x17C `, 2 B\.

BIOS help: Prefetchable Memory Range for this Root Bridge\.

Factory value: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.prefetchable-memory-pci-express-root-port-2



**Prefetchable Memory** (menu PCI Express Root Port 2), ` Setup+0x17E `, 2 B\.

BIOS help: Prefetchable Memory Range for this Root Bridge\.

Factory value: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.prefetchable-memory-pci-express-root-port-3



**Prefetchable Memory** (menu PCI Express Root Port 3), ` Setup+0x180 `, 2 B\.

BIOS help: Prefetchable Memory Range for this Root Bridge\.

Factory value: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.prefetchable-memory-pci-express-root-port-4



**Prefetchable Memory** (menu PCI Express Root Port 4), ` Setup+0x182 `, 2 B\.

BIOS help: Prefetchable Memory Range for this Root Bridge\.

Factory value: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.prefetchable-memory-pci-express-root-port-5



**Prefetchable Memory** (menu PCI Express Root Port 5), ` Setup+0x184 `, 2 B\.

BIOS help: Prefetchable Memory Range for this Root Bridge\.

Factory value: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.prefetchable-memory-pci-express-root-port-6



**Prefetchable Memory** (menu PCI Express Root Port 6), ` Setup+0x186 `, 2 B\.

BIOS help: Prefetchable Memory Range for this Root Bridge\.

Factory value: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.prefetchable-memory-pci-express-root-port-7



**Prefetchable Memory** (menu PCI Express Root Port 7), ` Setup+0x188 `, 2 B\.

BIOS help: Prefetchable Memory Range for this Root Bridge\.

Factory value: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.prefetchable-memory-pci-express-root-port-8



**Prefetchable Memory** (menu PCI Express Root Port 8), ` Setup+0x18A `, 2 B\.

BIOS help: Prefetchable Memory Range for this Root Bridge\.

Factory value: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.preset-search-dwell-time



**Preset Search Dwell Time** (menu NB PCIe Configuration), ` Setup+0x2C9 `, 2 B\.

BIOS help: PEG Gen3 Preset Search Dwell Time in \[ms]\.

Factory value: ` 1000 `\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.primary-display



**Primary Display** (menu Graphics Configuration), ` Setup+0x31E `, 1 B\.

Which graphics will be primary\. (manual p\. 41)

BIOS help: Select which of IGFX/PEG/PCI Graphics device should be Primary Display Or select SG for Switchable Gfx\.

Factory value: ` "Auto" `\.

Values:

 - ` "IGFX" ` = 0: integrated
 - ` "PEG" ` = 1: card in the PEG slot
 - ` "PCIE" ` = 2: card in a PCIe slot
 - ` "Auto" ` = 3: automatic



*Type:*
null or one of “IGFX”, “PEG”, “PCIE”, “Auto”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.primary-pcie



**Primary PCIE** (menu Graphics Configuration), ` Setup+0x320 `, 1 B\.

BIOS help: Select PCIE0/PCIE1/PCIE2/PCIE3/PCIE4/PCIE5/PCIE6/PCIE7 Graphics device should be Primary PCIE\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Select PEG0/PEG1/PEG2/PEG3 Graphics device should be Primary PEG\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Enable/Disable Processor Thermal Device\.

Factory value: ` "SA Thermal Device" `\.

Values:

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

BIOS help: Enabled: PCIe ASPM will be programmed after OpROM\. Disabled: PCIe ASPM will be programmed before OpROM\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: If Disabled, PS2 devices will be skipped\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: PTID SSDT table will be loaded if enabled\.

Factory value: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.putty-keypad-0x487



**Putty KeyPad** (menu without title), ` Setup+0x487 `, 1 B\.

BIOS help: Select FunctionKey and KeyPad on Putty\.

Factory value: ` "VT100" `\.

Values:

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

BIOS help: Select FunctionKey and KeyPad on Putty\.

Factory value: ` "VT100" `\.

Values:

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



**Pwd Authentication** (menu without title), ` Setup+0x029 `, 1 B\.

BIOS help: Determines whether state change of security device requires Password Authentication

Factory value: ` "Disable" `\.

Values:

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

Shows the vendor logo instead of POST messages\. (manual p\. 48)

BIOS help: Enables or disables Quiet Boot option

Factory value: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.raid0



**RAID0** (menu Software Feature Mask Configuration), ` Setup+0x213 `, 1 B\.

BIOS help: Enable or disable RAID0 feature\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable or disable RAID1 feature\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable or disable RAID10 feature\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable or disable RAID5 feature\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: RapidStart Display Save/Restore

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: RapidStart Display Type

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable RAPL PL 1\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Range\[0;2^14-1]= \[2047\.875;0] in W\.

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 16383 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rapl-pl-1-windowx



**RAPL PL 1 WindowX** (menu Memory RAPL), ` Setup+0x361 `, 1 B\.

BIOS help: Power PL 1 time window X value, (1/1024)\*(1+(x/4))\*(2^y)(0=Def)

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 3 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rapl-pl-1-windowy



**RAPL PL 1 WindowY** (menu Memory RAPL), ` Setup+0x362 `, 1 B\.

BIOS help: Power PL 1 time window Y value, (1/1024)\*(1+(x/4))\*(2^y)(0=Def)

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rapl-pl-2-enable



**RAPL PL 2 Enable** (menu Memory RAPL), ` Setup+0x35E `, 1 B\.

BIOS help: Enable or disable RAPL PL 2\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Range\[0;2^14-1]= \[2047\.875;0] in W\.

Factory value: ` 222 `\.



*Type:*
null or integer between 0 and 16383 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rapl-pl-2-windowx



**RAPL PL 2 WindowX** (menu Memory RAPL), ` Setup+0x35C `, 1 B\.

BIOS help: Power PL 2 time window X value, (1/1024)\*(1+(x/4))\*(2^y)(0=Def)

Factory value: ` 1 `\.



*Type:*
null or integer between 0 and 3 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rapl-pl-2-windowy



**RAPL PL 2 WindowY** (menu Memory RAPL), ` Setup+0x35D `, 1 B\.

BIOS help: Power PL 2 time window Y value, (1/1024)\*(1+(x/4))\*(2^y)(0=Def)

Factory value: ` 10 `\.



*Type:*
null or integer between 0 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rapl-pl-lock



**RAPL PL Lock** (menu Memory RAPL), ` Setup+0x35B `, 1 B\.

BIOS help: Enable or disable lock Rapl Limit register\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Power budget, range\[255;0], (0= 5\.3W Def)

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rapl-power-floor-ch1



**RAPL Power Floor Ch1** (menu Memory RAPL), ` Setup+0x359 `, 1 B\.

BIOS help: Power budget, range\[255;0], (0= 5\.3W Def)

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rc6-deep-rc6



**RC6+(Deep RC6)** (menu without title), ` Setup+0x2A9 `, 1 B\.

BIOS help: Check to enable Deep RC6 (RC6+) support\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Check to enable render standby support\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Read Energy Contribution, range\[255;0]\.

Factory value: ` 212 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.read-energy-ch0dimm1



**Read Energy Ch0Dimm1** (menu Dram Power Meter), ` Setup+0x37C `, 1 B\.

BIOS help: Read Energy Contribution, range\[255;0]\.

Factory value: ` 212 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.read-energy-ch1dimm0



**Read Energy Ch1Dimm0** (menu Dram Power Meter), ` Setup+0x387 `, 1 B\.

BIOS help: Read Energy Contribution, range\[255;0]\.

Factory value: ` 212 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.read-energy-ch1dimm1



**Read Energy Ch1Dimm1** (menu Dram Power Meter), ` Setup+0x386 `, 1 B\.

BIOS help: Read Energy Contribution, range\[255;0]\.

Factory value: ` 212 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.recorder-mode-0x481



**Recorder Mode** (menu without title), ` Setup+0x481 `, 1 B\.

BIOS help: On this mode enabled only text will be send\. This is to capture Terminal data\.

Factory value: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.recorder-mode-com0



**Recorder Mode** (menu COM0), ` Setup+0x480 `, 1 B\.

BIOS help: On this mode enabled only text will be send\. This is to capture Terminal data\.

Factory value: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.redirection-after-bios-post-0x489



**Redirection After BIOS POST** (menu without title), ` Setup+0x489 `, 1 B\.

Whether redirection keeps running after POST\.

BIOS help: The Settings specify if BootLoader is selected than Legacy console redirection is disabled before booting to Legacy OS\. Default value is Always Enable which means Legaacy console Redirection is enabled for Legacy OS\.

Factory value: ` "Always Enable" `\.

Values:

 - ` "Always Enable" ` = 0: always
 - ` "BootLoader" ` = 1: only until the boot loader starts



*Type:*
null or one of “Always Enable”, “BootLoader”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.redirection-after-bios-post-com0



**Redirection After BIOS POST** (menu COM0), ` Setup+0x488 `, 1 B\.

Whether redirection keeps running after POST\.

BIOS help: The Settings specify if BootLoader is selected than Legacy console redirection is disabled before booting to Legacy OS\. Default value is Always Enable which means Legaacy console Redirection is enabled for Legacy OS\.

Factory value: ` "Always Enable" `\.

Values:

 - ` "Always Enable" ` = 0: always
 - ` "BootLoader" ` = 1: only until the boot loader starts



*Type:*
null or one of “Always Enable”, “BootLoader”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.refresh-2x-mode



**Refresh 2x Mode** (menu Memory Power and Thermal Throttling), ` Setup+0x354 `, 1 B\.

BIOS help: Select 2x Refresh mode\.

Factory value: ` "Always" `\.

Values:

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

BIOS help: Enable or disable Refresh 2x support\.

Factory value: ` "Disabled" `\.

Values:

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

Lets PCIe devices use a looser transaction order (can speed up transfers)\. (manual p\. 26)

BIOS help: Enables or Disables PCI Express Device Relaxed Ordering\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reserved-i-o-pci-express-root-port-1



**Reserved I/O** (menu PCI Express Root Port 1), ` Setup+0x194 `, 1 B\.

BIOS help: Reserved I/O (4K/8K/12K/16K/…/48K) Range for this Root Bridge\.

Factory value: ` 4 `\.



*Type:*
null or integer between 4 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reserved-i-o-pci-express-root-port-2



**Reserved I/O** (menu PCI Express Root Port 2), ` Setup+0x195 `, 1 B\.

BIOS help: Reserved I/O (4K/8K/12K/16K/…/48K) Range for this Root Bridge\.

Factory value: ` 4 `\.



*Type:*
null or integer between 4 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reserved-i-o-pci-express-root-port-3



**Reserved I/O** (menu PCI Express Root Port 3), ` Setup+0x196 `, 1 B\.

BIOS help: Reserved I/O (4K/8K/12K/16K/…/48K) Range for this Root Bridge\.

Factory value: ` 4 `\.



*Type:*
null or integer between 4 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reserved-i-o-pci-express-root-port-4



**Reserved I/O** (menu PCI Express Root Port 4), ` Setup+0x197 `, 1 B\.

BIOS help: Reserved I/O (4K/8K/12K/16K/…/48K) Range for this Root Bridge\.

Factory value: ` 4 `\.



*Type:*
null or integer between 4 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reserved-i-o-pci-express-root-port-5



**Reserved I/O** (menu PCI Express Root Port 5), ` Setup+0x198 `, 1 B\.

BIOS help: Reserved I/O (4K/8K/12K/16K/…/48K) Range for this Root Bridge\.

Factory value: ` 4 `\.



*Type:*
null or integer between 4 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reserved-i-o-pci-express-root-port-6



**Reserved I/O** (menu PCI Express Root Port 6), ` Setup+0x199 `, 1 B\.

BIOS help: Reserved I/O (4K/8K/12K/16K/…/48K) Range for this Root Bridge\.

Factory value: ` 4 `\.



*Type:*
null or integer between 4 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reserved-i-o-pci-express-root-port-7



**Reserved I/O** (menu PCI Express Root Port 7), ` Setup+0x19A `, 1 B\.

BIOS help: Reserved I/O (4K/8K/12K/16K/…/48K) Range for this Root Bridge\.

Factory value: ` 8 `\.



*Type:*
null or integer between 4 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reserved-i-o-pci-express-root-port-8



**Reserved I/O** (menu PCI Express Root Port 8), ` Setup+0x19B `, 1 B\.

BIOS help: Reserved I/O (4K/8K/12K/16K/…/48K) Range for this Root Bridge\.

Factory value: ` 8 `\.



*Type:*
null or integer between 4 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-alignment-0x174



**Reseved Memory Alignment** (menu without title), ` Setup+0x174 `, 1 B\.

BIOS help: Reseved Memory Alignment (0 - 31 bits)

Factory value: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-alignment-0x175



**Reseved Memory Alignment** (menu without title), ` Setup+0x175 `, 1 B\.

BIOS help: Reseved Memory Alignment (0 - 31 bits)

Factory value: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-alignment-0x176



**Reseved Memory Alignment** (menu without title), ` Setup+0x176 `, 1 B\.

BIOS help: Reseved Memory Alignment (0 - 31 bits)

Factory value: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-alignment-0x177



**Reseved Memory Alignment** (menu without title), ` Setup+0x177 `, 1 B\.

BIOS help: Reseved Memory Alignment (0 - 31 bits)

Factory value: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-alignment-0x178



**Reseved Memory Alignment** (menu without title), ` Setup+0x178 `, 1 B\.

BIOS help: Reseved Memory Alignment (0 - 31 bits)

Factory value: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-alignment-0x179



**Reseved Memory Alignment** (menu without title), ` Setup+0x179 `, 1 B\.

BIOS help: Reseved Memory Alignment (0 - 31 bits)

Factory value: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-alignment-0x17a



**Reseved Memory Alignment** (menu without title), ` Setup+0x17A `, 1 B\.

BIOS help: Reseved Memory Alignment (0 - 31 bits)

Factory value: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-alignment-0x17b



**Reseved Memory Alignment** (menu without title), ` Setup+0x17B `, 1 B\.

BIOS help: Reseved Memory Alignment (0 - 31 bits)

Factory value: ` 1 `\.



*Type:*
null or integer between 1 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-pci-express-root-port-1



**Reseved Memory** (menu PCI Express Root Port 1), ` Setup+0x164 `, 2 B\.

BIOS help: Reserved Memory Range for this Root Bridge\.

Factory value: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-pci-express-root-port-2



**Reseved Memory** (menu PCI Express Root Port 2), ` Setup+0x166 `, 2 B\.

BIOS help: Reserved Memory Range for this Root Bridge\.

Factory value: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-pci-express-root-port-3



**Reseved Memory** (menu PCI Express Root Port 3), ` Setup+0x168 `, 2 B\.

BIOS help: Reserved Memory Range for this Root Bridge\.

Factory value: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-pci-express-root-port-4



**Reseved Memory** (menu PCI Express Root Port 4), ` Setup+0x16A `, 2 B\.

BIOS help: Reserved Memory Range for this Root Bridge\.

Factory value: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-pci-express-root-port-5



**Reseved Memory** (menu PCI Express Root Port 5), ` Setup+0x16C `, 2 B\.

BIOS help: Reserved Memory Range for this Root Bridge\.

Factory value: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-pci-express-root-port-6



**Reseved Memory** (menu PCI Express Root Port 6), ` Setup+0x16E `, 2 B\.

BIOS help: Reserved Memory Range for this Root Bridge\.

Factory value: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-pci-express-root-port-7



**Reseved Memory** (menu PCI Express Root Port 7), ` Setup+0x170 `, 2 B\.

BIOS help: Reserved Memory Range for this Root Bridge\.

Factory value: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.reseved-memory-pci-express-root-port-8



**Reseved Memory** (menu PCI Express Root Port 8), ` Setup+0x172 `, 2 B\.

BIOS help: Reserved Memory Range for this Root Bridge\.

Factory value: ` 10 `\.



*Type:*
null or integer between 1 and 20 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.resolution-100x31-0x483



**Resolution 100x31** (menu without title), ` Setup+0x483 `, 1 B\.

BIOS help: Enables or disables extended terminal resolution

Factory value: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.resolution-100x31-com0



**Resolution 100x31** (menu COM0), ` Setup+0x482 `, 1 B\.

BIOS help: Enables or disables extended terminal resolution

Factory value: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.restore-ac-power-loss



**Restore AC Power Loss** (menu PCH-IO Configuration), ` Setup+0x19E `, 1 B\.

What the machine does when power comes back\. (manual p\. 44)

BIOS help: Select AC power state when power is re-applied after a power failure\.

Factory value: ` "Power Off" `\.

Values:

 - ` "Power Off" ` = 0: stays off
 - ` "Power On" ` = 1: powers on
 - ` "Last State" ` = 2: returns to the state before the outage



*Type:*
null or one of “Power Off”, “Power On”, “Last State”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.restore-pcie-registers



**Restore PCIE Registers** (menu PCI Express Settings), ` Setup+0x010 `, 1 B\.

After resume from S3, restores the PCIe configuration that no driver sets up\. (manual p\. 26)

BIOS help: On non-PCI Express aware OS’s (Pre Windows Vista) some devices may not be correctly reinitialized after S3\. Enabling this restors PCI Express device configurations on S3 resume\. Warning: Enabling this may cause issues with other hardware after S3 resume\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 255: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.ri-support



**RI Support** (menu Memory Configuration), ` Setup+0x340 `, 1 B\.

BIOS help: Enable or disable Rank Interleave support\. NOTE: RI and HORI can not be enabled at the same time\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rmh1

**RMH1** (menu without title), ` Setup+0x1A2 `, 1 B\.

BIOS help: Enable or disable RMH1\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable or disable RmtCrosserEnable support\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Route USB 2\.0 pins to EHCI or XHCI\.

Factory value: ` "Route all Pins to EHCI" `\.

Values:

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

BIOS help: Enable or disable bytes 38h-3Fh in the upper and lower 128-byte bank of RTC RAM lockdown\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: RTD3 entry timeout when screen off

Factory value: ` 500 `\.



*Type:*
null or integer between 0 and 10000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rtd3-entry-timeout-when-screen-off-0x284



**RTD3 entry timeout when screen off** (menu LPSS Configuration), ` Setup+0x284 `, 2 B\.

BIOS help: RTD3 entry timeout when screen off

Factory value: ` 500 `\.



*Type:*
null or integer between 0 and 10000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rtd3-entry-timeout-when-screen-off-0x28a



**RTD3 entry timeout when screen off** (menu LPSS Configuration), ` Setup+0x28A `, 2 B\.

BIOS help: RTD3 entry timeout when screen off

Factory value: ` 500 `\.



*Type:*
null or integer between 0 and 10000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rtd3-entry-timeout-when-screen-off-0x28e



**RTD3 entry timeout when screen off** (menu LPSS Configuration), ` Setup+0x28E `, 2 B\.

BIOS help: RTD3 entry timeout when screen off

Factory value: ` 500 `\.



*Type:*
null or integer between 0 and 10000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rtd3-entry-timeout-when-screen-off-0x292



**RTD3 entry timeout when screen off** (menu LPSS Configuration), ` Setup+0x292 `, 2 B\.

BIOS help: RTD3 entry timeout when screen off

Factory value: ` 500 `\.



*Type:*
null or integer between 0 and 10000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rtd3-entry-timeout-when-screen-off-0x296



**RTD3 entry timeout when screen off** (menu LPSS Configuration), ` Setup+0x296 `, 2 B\.

BIOS help: RTD3 entry timeout when screen off

Factory value: ` 500 `\.



*Type:*
null or integer between 0 and 10000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rtd3-entry-timeout-when-screen-on-0x26e



**RTD3 entry timeout when screen on** (menu LPSS Configuration), ` Setup+0x26E `, 2 B\.

BIOS help: RTD3 entry timeout when screen on

Factory value: ` 2000 `\.



*Type:*
null or integer between 0 and 10000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rtd3-entry-timeout-when-screen-on-0x286



**RTD3 entry timeout when screen on** (menu LPSS Configuration), ` Setup+0x286 `, 2 B\.

BIOS help: RTD3 entry timeout when screen on

Factory value: ` 2000 `\.



*Type:*
null or integer between 0 and 10000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rtd3-entry-timeout-when-screen-on-0x28c



**RTD3 entry timeout when screen on** (menu LPSS Configuration), ` Setup+0x28C `, 2 B\.

BIOS help: RTD3 entry timeout when screen on

Factory value: ` 2000 `\.



*Type:*
null or integer between 0 and 10000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rtd3-entry-timeout-when-screen-on-0x290



**RTD3 entry timeout when screen on** (menu LPSS Configuration), ` Setup+0x290 `, 2 B\.

BIOS help: RTD3 entry timeout when screen on

Factory value: ` 2000 `\.



*Type:*
null or integer between 0 and 10000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rtd3-entry-timeout-when-screen-on-0x294



**RTD3 entry timeout when screen on** (menu LPSS Configuration), ` Setup+0x294 `, 2 B\.

BIOS help: RTD3 entry timeout when screen on

Factory value: ` 2000 `\.



*Type:*
null or integer between 0 and 10000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rtd3-entry-timeout-when-screen-on-0x298



**RTD3 entry timeout when screen on** (menu LPSS Configuration), ` Setup+0x298 `, 2 B\.

BIOS help: RTD3 entry timeout when screen on

Factory value: ` 2000 `\.



*Type:*
null or integer between 0 and 10000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.rtd3-support



**RTD3 Support** (menu Platform Misc Configuration), ` Setup+0x400 `, 1 B\.

BIOS help: RTD3 SSDT table will be loaded if enabled\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable/Disable the entry to C7 state \[Run-time controll]\. Don’t enable this feature until you have all the approiate Save/Restore Controller/Endpoint state\.

Factory value: ` "Enabled" `\.

Values:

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

Re-runs the video BIOS (VBIOS) after resume from S3\. (manual p\. 27)

BIOS help: Enable or Disable S3 Video Repost

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-controller-s



**SATA Controller(s)** (menu SATA Configuration), ` Setup+0x1D4 `, 1 B\.

Turns the SATA controller on or off\. (manual p\. 31)

BIOS help: Enable or disable SATA Device\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-controller-speed



**SATA Controller Speed** (menu SATA Configuration), ` Setup+0x1DA `, 1 B\.

Highest speed of the SATA links\. (manual p\. 31)

BIOS help: Indicates the maximum speed the SATA controller can support\.

Factory value: ` "Default" `\.

Values:

 - ` "Default" ` = 0: highest supported
 - ` "Gen1" ` = 1: 1\.5 Gb/s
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

Type of device on the port (rotating disk or SSD)\. (manual p\. 31)

BIOS help: Identify the SATA port is connected to Solid State Drive or Hard Disk Drive\.

Factory value: ` "Hard Disk Drive" `\.

Values:

 - ` "Hard Disk Drive" ` = 0: rotating disk
 - ` "Solid State Drive" ` = 1: SSD



*Type:*
null or one of “Hard Disk Drive”, “Solid State Drive”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-device-type-0x1f4



**SATA Device Type** (menu SATA Configuration), ` Setup+0x1F4 `, 1 B\.

Type of device on the port (rotating disk or SSD)\. (manual p\. 31)

BIOS help: Identify the SATA port is connected to Solid State Drive or Hard Disk Drive\.

Factory value: ` "Hard Disk Drive" `\.

Values:

 - ` "Hard Disk Drive" ` = 0: rotating disk
 - ` "Solid State Drive" ` = 1: SSD



*Type:*
null or one of “Hard Disk Drive”, “Solid State Drive”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-device-type-0x1f5



**SATA Device Type** (menu SATA Configuration), ` Setup+0x1F5 `, 1 B\.

Type of device on the port (rotating disk or SSD)\. (manual p\. 31)

BIOS help: Identify the SATA port is connected to Solid State Drive or Hard Disk Drive\.

Factory value: ` "Hard Disk Drive" `\.

Values:

 - ` "Hard Disk Drive" ` = 0: rotating disk
 - ` "Solid State Drive" ` = 1: SSD



*Type:*
null or one of “Hard Disk Drive”, “Solid State Drive”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-device-type-0x1f6



**SATA Device Type** (menu SATA Configuration), ` Setup+0x1F6 `, 1 B\.

Type of device on the port (rotating disk or SSD)\. (manual p\. 31)

BIOS help: Identify the SATA port is connected to Solid State Drive or Hard Disk Drive\.

Factory value: ` "Hard Disk Drive" `\.

Values:

 - ` "Hard Disk Drive" ` = 0: rotating disk
 - ` "Solid State Drive" ` = 1: SSD



*Type:*
null or one of “Hard Disk Drive”, “Solid State Drive”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-device-type-0x1f7



**SATA Device Type** (menu SATA Configuration), ` Setup+0x1F7 `, 1 B\.

Type of device on the port (rotating disk or SSD)\. (manual p\. 31)

BIOS help: Identify the SATA port is connected to Solid State Drive or Hard Disk Drive\.

Factory value: ` "Hard Disk Drive" `\.

Values:

 - ` "Hard Disk Drive" ` = 0: rotating disk
 - ` "Solid State Drive" ` = 1: SSD



*Type:*
null or one of “Hard Disk Drive”, “Solid State Drive”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-device-type-0x1f8



**SATA Device Type** (menu SATA Configuration), ` Setup+0x1F8 `, 1 B\.

Type of device on the port (rotating disk or SSD)\. (manual p\. 31)

BIOS help: Identify the SATA port is connected to Solid State Drive or Hard Disk Drive\.

Factory value: ` "Hard Disk Drive" `\.

Values:

 - ` "Hard Disk Drive" ` = 0: rotating disk
 - ` "Solid State Drive" ` = 1: SSD



*Type:*
null or one of “Hard Disk Drive”, “Solid State Drive”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-devslep-idle-timeout-config-0x203



**SATA DEVSLEP Idle Timeout Config** (menu SATA Configuration), ` Setup+0x203 `, 1 B\.

BIOS help: Enable/Disable SATA DTIO Config

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable/Disable SATA DTIO Config

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable/Disable SATA DTIO Config

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable/Disable SATA DTIO Config

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: DITO Multiplier Value

Factory value: ` 15 `\.



*Type:*
null or integer between 0 and 15 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-dito-multiplier-value-0x208



**SATA DITO Multiplier Value** (menu SATA Configuration), ` Setup+0x208 `, 1 B\.

BIOS help: DITO Multiplier Value

Factory value: ` 15 `\.



*Type:*
null or integer between 0 and 15 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-dito-multiplier-value-0x209



**SATA DITO Multiplier Value** (menu SATA Configuration), ` Setup+0x209 `, 1 B\.

BIOS help: DITO Multiplier Value

Factory value: ` 15 `\.



*Type:*
null or integer between 0 and 15 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-dito-multiplier-value-0x20a



**SATA DITO Multiplier Value** (menu SATA Configuration), ` Setup+0x20A `, 1 B\.

BIOS help: DITO Multiplier Value

Factory value: ` 15 `\.



*Type:*
null or integer between 0 and 15 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-dtio-value-0x20b



**SATA DTIO Value** (menu SATA Configuration), ` Setup+0x20B `, 2 B\.

BIOS help: DEVSLEP Idle Timeout Value

Factory value: ` 625 `\.



*Type:*
null or integer between 0 and 1000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-dtio-value-0x20d



**SATA DTIO Value** (menu SATA Configuration), ` Setup+0x20D `, 2 B\.

BIOS help: DEVSLEP Idle Timeout Value

Factory value: ` 625 `\.



*Type:*
null or integer between 0 and 1000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-dtio-value-0x20f



**SATA DTIO Value** (menu SATA Configuration), ` Setup+0x20F `, 2 B\.

BIOS help: DEVSLEP Idle Timeout Value

Factory value: ` 625 `\.



*Type:*
null or integer between 0 and 1000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-dtio-value-0x211



**SATA DTIO Value** (menu SATA Configuration), ` Setup+0x211 `, 2 B\.

BIOS help: DEVSLEP Idle Timeout Value

Factory value: ` 625 `\.



*Type:*
null or integer between 1 and 1000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-mode-selection-0x1d5



**SATA Mode Selection** (menu SATA Configuration), ` Setup+0x1D5 `, 1 B\.

Mode of the SATA controller\. (manual p\. 31)

BIOS help: Determines how SATA controller(s) operate\.

Factory value: ` "AHCI" `\.

Values:

 - ` "IDE" ` = 0: IDE compatibility mode
 - ` "AHCI" ` = 1: native AHCI (NCQ, hot plug), recommended for Linux
 - ` "RAID" ` = 2: Intel RST RAID



*Type:*
null or one of “IDE”, “AHCI”, “RAID”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-mode-selection-0x1d6



**SATA Mode Selection** (menu SATA Configuration), ` Setup+0x1D6 `, 1 B\.

Mode of the SATA controller\. (manual p\. 31)

BIOS help: Determines how SATA controller(s) operate\.

Factory value: ` "AHCI" `\.

Values:

 - ` "AHCI" ` = 1: native AHCI (NCQ, hot plug), recommended for Linux
 - ` "RAID" ` = 2: Intel RST RAID



*Type:*
null or one of “AHCI”, “RAID”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sata-support



**SATA Support** (menu Boot), ` Setup+0x01A `, 1 B\.

Factory value: ` "HDD Only" `\.

Values:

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

BIOS help: Enable or disable Test Mode\.

Factory value: ` "Legacy ROM" `\.

Values:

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

BIOS help: Enable or disable SB Compatible Revision ID\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enables/Disables the LPSS Controller

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Select SDVO panel used by Internal Graphics Device by selecting the appropriate setup item\.

Factory value: ` "VBIOS Default" `\.

Values:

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

BIOS help: Enable or disable Root PCI Express System Error on Correctable Error\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable Root PCI Express System Error on Correctable Error\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable Root PCI Express System Error on Correctable Error\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable Root PCI Express System Error on Correctable Error\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable Root PCI Express System Error on Correctable Error\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable Root PCI Express System Error on Correctable Error\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable Root PCI Express System Error on Correctable Error\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable Root PCI Express System Error on Correctable Error\.

Factory value: ` "Disabled" `\.

Values:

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

Second display used during boot\. (manual p\. 42)

BIOS help: Select Secondary Display Device

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: none
 - ` "CRT" ` = 4: VGA
 - ` "LVDS" ` = 8: LVDS panel
 - ` "EFP2" ` = 64: digital output (HDMI)



*Type:*
null or one of “Disabled”, “CRT”, “LVDS”, “EFP2”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.security-device-support



**Security Device Support** (menu Trusted Computing), ` Setup+0x025 `, 1 B\.

Turns on TPM support in the BIOS and hands the TPM over to the OS\. (manual p\. 28)

BIOS help: Enables or Disables BIOS support for security device\. O\.S\. will not show Security Device\. TCG EFI protocol and INT1A interface will not be available\.

Factory value: ` "Disable" `\.

Values:

 - ` "Disable" ` = 0: TPM not used by the BIOS
 - ` "Enable" ` = 1: TPM is active



*Type:*
null or one of “Disable”, “Enable”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.sefe-pci-express-root-port-1



**SEFE** (menu PCI Express Root Port 1), ` Setup+0x0DC `, 1 B\.

BIOS help: Enable or disable Root PCI Express System Error on Fatal Error\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable Root PCI Express System Error on Fatal Error\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable Root PCI Express System Error on Fatal Error\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable Root PCI Express System Error on Fatal Error\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable Root PCI Express System Error on Fatal Error\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable Root PCI Express System Error on Fatal Error\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable Root PCI Express System Error on Fatal Error\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable Root PCI Express System Error on Fatal Error\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable(Enable =Def)\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Range \[64K-1;512] in DLCK800s, (512= Def)\.

Factory value: ` 512 `\.



*Type:*
null or integer between 512 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.senfe-pci-express-root-port-1



**SENFE** (menu PCI Express Root Port 1), ` Setup+0x0E4 `, 1 B\.

BIOS help: Enable or disable Root PCI Express System Error on Non-Fatal Error\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable Root PCI Express System Error on Non-Fatal Error\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable Root PCI Express System Error on Non-Fatal Error\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable Root PCI Express System Error on Non-Fatal Error\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable Root PCI Express System Error on Non-Fatal Error\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable Root PCI Express System Error on Non-Fatal Error\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable Root PCI Express System Error on Non-Fatal Error\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable Root PCI Express System Error on Non-Fatal Error\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enables/Disables the Vendor Sensor

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable/Disable Sensor standby mode

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Delay after applying power to SensorHub device after VR Ramp delay has elapsed\.

Factory value: ` 68 `\.



*Type:*
null or integer between 0 and 1000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.serial-irq-mode



**Serial IRQ Mode** (menu PCH-IO Configuration), ` Setup+0x08D `, 1 B\.

BIOS help: Configure Serial IRQ Mode\.

Factory value: ` "Continuous" `\.

Values:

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

Turns serial port COM1 on or off\. (manual p\. 37)

BIOS help: Enable or Disable Serial Port (COM)

Factory value: true\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.serial-port-pnp0501-1-nv-0x000



**Serial Port** (menu Serial Port 1 Configuration), ` PNP0501_1_NV+0x000 `, 1 B\.

Turns serial port COM1 on or off\. (manual p\. 37)

BIOS help: Enable or Disable Serial Port (COM)

Factory value: true\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.serial-port-serial-port-2-configuration



**Serial Port** (menu Serial Port 2 Configuration), ` PNP0501_2_NV+0x000 `, 1 B\.

Turns serial port COM2 on or off\. (manual p\. 37)

BIOS help: Enable or Disable Serial Port (COM)

Factory value: true\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.serial-port-serial-port-3-configuration



**Serial Port** (menu Serial Port 3 Configuration), ` PNP0501_3_NV+0x000 `, 1 B\.

Turns serial port COM3 on or off\. (manual p\. 37)

BIOS help: Enable or Disable Serial Port (COM)

Factory value: true\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.serr-generation



**SERR\# Generation** (menu PCI Subsystem Settings), ` Setup+0x004 `, 1 B\.

Whether a serious PCI system error raises the SERR\# signal\. (manual p\. 25)

BIOS help: Enables or Disables PCI Device to Generate SERR\#\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.setup-item-hidden



**Setup Item Hidden** (menu Advanced), ` Setup+0x49F `, 1 B\.

BIOS help: Remove setup item\.

Factory value: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.setup-prompt-timeout



**Setup Prompt Timeout** (menu Boot), ` Timeout+0x000 `, 2 B\.

How many seconds to wait for a key to enter setup\. 65535 = wait forever\. (manual p\. 48)

BIOS help: Number of seconds to wait for setup activation key\. 65535(0xFFFF) means indefinite waiting\.

Factory value: ` 1 `\.



*Type:*
null or integer between 1 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.skin-device



**Skin Device** (menu DPTF Configuration), ` Setup+0x443 `, 1 B\.

BIOS help: Enable/Disable Skin Thermal Device\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable/Disable SLP_LAN\# Low on DC Power\.

Factory value: ` "Enabled" `\.

Values:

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

Minimum length of the SLP_S4 signal (how long power is cut when entering S4/S5)\. (manual p\. 44)

BIOS help: Select a minimum assertion width of the SLP_S4\# signal

Factory value: ` "1-2 Seconds" `\.

Values:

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

BIOS help: Enable or disable Smart Response Technology\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Run SMART Self Test on all HDDs during POST\.

Factory value: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.smbus-buffer-length



**SMBus Buffer Length** (menu Platform Thermal Configuration), ` Setup+0x238 `, 1 B\.

BIOS help: SMBus Block Read message length for EC\.

Factory value: ` "20" `\.

Values:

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

BIOS help: Enable or disable SMI lockdown\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Snoop Latency Multiplier for PCH PCIE\.

Factory value: ` "1024 ns" `\.

Values:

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

BIOS help: Snoop Latency Multiplier for PCH PCIE\.

Factory value: ` "1024 ns" `\.

Values:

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

BIOS help: Snoop Latency Multiplier for PCH PCIE\.

Factory value: ` "1024 ns" `\.

Values:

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

BIOS help: Snoop Latency Multiplier for PCH PCIE\.

Factory value: ` "1024 ns" `\.

Values:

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

BIOS help: Snoop Latency Multiplier for PCH PCIE\.

Factory value: ` "1024 ns" `\.

Values:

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

BIOS help: Snoop Latency Multiplier for PCH PCIE\.

Factory value: ` "1024 ns" `\.

Values:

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

BIOS help: Snoop Latency Multiplier for PCH PCIE\.

Factory value: ` "1024 ns" `\.

Values:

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

BIOS help: Snoop Latency Multiplier for PCH PCIE\.

Factory value: ` "1024 ns" `\.

Values:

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

BIOS help: Snoop Latency Ocerride for PCH PCIE\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Snoop Latency Ocerride for PCH PCIE\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Snoop Latency Ocerride for PCH PCIE\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Snoop Latency Ocerride for PCH PCIE\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Snoop Latency Ocerride for PCH PCIE\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Snoop Latency Ocerride for PCH PCIE\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Snoop Latency Ocerride for PCH PCIE\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Snoop Latency Ocerride for PCH PCIE\.

Factory value: ` "Auto" `\.

Values:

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

BIOS help: Snoop Latency Value for PCH PCIE\.

Factory value: ` 60 `\.



*Type:*
null or integer between 0 and 252 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.snoop-latency-value-pci-express-root-port-2



**Snoop Latency Value** (menu PCI Express Root Port 2), ` Setup+0x13D `, 1 B\.

BIOS help: Snoop Latency Value for PCH PCIE\.

Factory value: ` 60 `\.



*Type:*
null or integer between 0 and 252 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.snoop-latency-value-pci-express-root-port-3



**Snoop Latency Value** (menu PCI Express Root Port 3), ` Setup+0x13E `, 1 B\.

BIOS help: Snoop Latency Value for PCH PCIE\.

Factory value: ` 60 `\.



*Type:*
null or integer between 0 and 252 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.snoop-latency-value-pci-express-root-port-4



**Snoop Latency Value** (menu PCI Express Root Port 4), ` Setup+0x13F `, 1 B\.

BIOS help: Snoop Latency Value for PCH PCIE\.

Factory value: ` 60 `\.



*Type:*
null or integer between 0 and 252 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.snoop-latency-value-pci-express-root-port-5



**Snoop Latency Value** (menu PCI Express Root Port 5), ` Setup+0x140 `, 1 B\.

BIOS help: Snoop Latency Value for PCH PCIE\.

Factory value: ` 60 `\.



*Type:*
null or integer between 0 and 252 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.snoop-latency-value-pci-express-root-port-6



**Snoop Latency Value** (menu PCI Express Root Port 6), ` Setup+0x141 `, 1 B\.

BIOS help: Snoop Latency Value for PCH PCIE\.

Factory value: ` 60 `\.



*Type:*
null or integer between 0 and 252 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.snoop-latency-value-pci-express-root-port-7



**Snoop Latency Value** (menu PCI Express Root Port 7), ` Setup+0x142 `, 1 B\.

BIOS help: Snoop Latency Value for PCH PCIE\.

Factory value: ` 60 `\.



*Type:*
null or integer between 0 and 252 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.snoop-latency-value-pci-express-root-port-8



**Snoop Latency Value** (menu PCI Express Root Port 8), ` Setup+0x143 `, 1 B\.

BIOS help: Snoop Latency Value for PCH PCIE\.

Factory value: ` 60 `\.



*Type:*
null or integer between 0 and 252 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.spi0-controller



**SPI0 Controller** (menu LPSS Configuration), ` Setup+0x245 `, 1 B\.

BIOS help: Enables/Disables the LPSS Controller

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enables/Disables the LPSS Controller

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: On an edge detect from 0 to 1, the PCH starts a COMRESET initialization sequence to the device\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: On an edge detect from 0 to 1, the PCH starts a COMRESET initialization sequence to the device\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: On an edge detect from 0 to 1, the PCH starts a COMRESET initialization sequence to the device\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: On an edge detect from 0 to 1, the PCH starts a COMRESET initialization sequence to the device\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: On an edge detect from 0 to 1, the PCH starts a COMRESET initialization sequence to the device\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: On an edge detect from 0 to 1, the PCH starts a COMRESET initialization sequence to the device\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: >>Hardware: Spread is controlled by chip; >>Software: Spread is controlled by BIOS\.

Factory value: ` "Off" `\.

Values:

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

BIOS help: StandarSpeed SCL High

Factory value: ` 432 `\.



*Type:*
null or integer between 6 and 65525 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.standarspeed-scl-high-0x272



**StandarSpeed SCL High** (menu LPSS Configuration), ` Setup+0x272 `, 2 B\.

BIOS help: StandarSpeed SCL High

Factory value: ` 432 `\.



*Type:*
null or integer between 6 and 65525 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.standarspeed-scl-hold-0x25e



**StandarSpeed SCL Hold** (menu LPSS Configuration), ` Setup+0x25E `, 2 B\.

BIOS help: StandarSpeed SCL Hold

Factory value: ` 9 `\.



*Type:*
null or integer between 1 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.standarspeed-scl-hold-0x276



**StandarSpeed SCL Hold** (menu LPSS Configuration), ` Setup+0x276 `, 2 B\.

BIOS help: StandarSpeed SCL Hold

Factory value: ` 9 `\.



*Type:*
null or integer between 1 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.standarspeed-scl-low-0x25c



**StandarSpeed SCL Low** (menu LPSS Configuration), ` Setup+0x25C `, 2 B\.

BIOS help: StandarSpeed SCL Low

Factory value: ` 507 `\.



*Type:*
null or integer between 8 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.standarspeed-scl-low-0x274



**StandarSpeed SCL Low** (menu LPSS Configuration), ` Setup+0x274 `, 2 B\.

BIOS help: StandarSpeed SCL Low

Factory value: ` 507 `\.



*Type:*
null or integer between 8 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.stop-bits-0x475



**Stop Bits** (menu without title), ` Setup+0x475 `, 1 B\.

BIOS help: Stop bits indicate the end of a serial data packet\. (A start bit indicates the beginning)\. The standard setting is 1 stop bit\. Communication with slow devices may require more than 1 stop bit\.

Factory value: ` "1" `\.

Values:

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

BIOS help: Stop bits indicate the end of a serial data packet\. (A start bit indicates the beginning)\. The standard setting is 1 stop bit\. Communication with slow devices may require more than 1 stop bit\.

Factory value: ` "1" `\.

Values:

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

Subtractive decoding: the port also accepts unclaimed addresses (for bridges to legacy PCI)\. (manual p\. 45)

BIOS help: Enable or disable PCI Express Subtractive Decode\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.subtractive-decode-port



**Subtractive Decode Port\#** (menu PCI Express Configuration), ` Setup+0x09B `, 1 B\.

BIOS help: Select PCI Express Subtractive Decode Root Port\. User to ensure port availability

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 7 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.summary-screen



**Summary Screen** (menu Info Report Configuration), ` Setup+0x3EA `, 1 B\.

BIOS help: Summary Screen Support Enabled/Disabled

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Perform PEG Swing Control, on IVB C0 and Later\.

Factory value: ` "Full" `\.

Values:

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

BIOS help: Enables/Disables the Synaptics TouchPad

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Choose the system default language

Factory value: ` 0 `\.

Values:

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

BIOS help: Offset from the factory TCC activation temperature

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 50 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.tcl



**tCL** (menu Custom Profile Control), ` Setup+0x392 `, 2 B\.

BIOS help: Cas Latency Range 4-18\.

Factory value: ` 4 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.tcm-active-status



**TCM Active Status:** (menu Trusted Computing), ` Setup+0x023 `, 1 B\.

BIOS help: Provides the current Capability state of the security device

Factory value: ` "Deactivated" `\.

Values:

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

BIOS help: Provides the current Capability state of the security device

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Provides current Ownership state\. ie: Owned or Unowned

Factory value: ` "Unowned" `\.

Values:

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

BIOS help: Enable/Disable Security Device\. NOTE: Your Computer will reboot during restart in order to change State of the Device\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Minimum CAS Write Latency Time (tCWLmin)\.

Factory value: ` 5 `\.



*Type:*
null or integer between 0 and 12 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.terminal-type-0x47d



**Terminal Type** (menu without title), ` Setup+0x47D `, 1 B\.

Terminal emulation for the redirected console\.

BIOS help: Emulation: ANSI: Extended ASCII char set\. VT100: ASCII char set\. VT100+: Extends VT100 to support color, function keys, etc\. VT-UTF8: Uses UTF8 encoding to map Unicode chars onto 1 or more bytes\.

Factory value: ` "ANSI" `\.

Values:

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

Terminal emulation for the redirected console\.

BIOS help: Emulation: ANSI: Extended ASCII char set\. VT100: ASCII char set\. VT100+: Extends VT100 to support color, function keys, etc\. VT-UTF8: Uses UTF8 encoding to map Unicode chars onto 1 or more bytes\.

Factory value: ` "ANSI" `\.

Values:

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

Terminal emulation for the redirected console\.

BIOS help: VT-UTF8 is the preferred terminal type for out-of-band management\. The next best choice is VT100+ and then VT100\. See above, in Console Redirection Settings page, for more Help with Terminal Type/Emulation\.

Factory value: ` "VT-UTF8" `\.

Values:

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

BIOS help: Min Four Activate Window Delay Time 1-586\.

Factory value: ` 10 `\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.thermal-device-b0-d4-f0



**Thermal Device (B0:D4:F0)** (menu System Agent (SA) Configuration), ` Setup+0x311 `, 1 B\.

BIOS help: Enable or disable SA Thermal Device\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable Packet Error Checking (PEC) for SMBus Block Read

Factory value: false\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.throttler-ckemin-defeature



**Throttler CKEMin Defeature** (menu Memory Power and Thermal Throttling), ` Setup+0x38D `, 1 B\.

BIOS help: On or Off(Off =Def)\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: For LPDDR Only: On or Off\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Range \[64K-1;512] in DLCK800s, (512= Def)\.

Factory value: ` 48 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.throttler-ckemin-timer-for-lpddr



**Throttler CKEMin Timer For LPDDR** (menu Memory Power and Thermal Throttling), ` Setup+0x390 `, 1 B\.

BIOS help: For LPDDR Only: Timer value for CKEMin, range\[255;0]\. Reqd min of SC_ROUND_T + BYTE_LENGTH (4)\.

Factory value: ` 64 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.timing-margin-steps



**Timing Margin Steps** (menu NB PCIe Configuration), ` Setup+0x2CB `, 1 B\.

BIOS help: Number of margin steps during Preset Search, \[1…255]\.

Factory value: ` 2 `\.



*Type:*
null or integer between 1 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.timing-start-margin



**Timing Start Margin** (menu NB PCIe Configuration), ` Setup+0x2CC `, 1 B\.

BIOS help: The starting value for the backward margin search, \[4…255]\.

Factory value: ` 15 `\.



*Type:*
null or integer between 4 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.toggle-ec



**Toggle EC** (menu PCH-IO Configuration), ` Setup+0x07D `, 1 B\.

BIOS help: Enable or disable Toggle EC

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Delay after applying power to TouchPad device after VR Ramp delay has elapsed\.

Factory value: ` 68 `\.



*Type:*
null or integer between 0 and 1000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.touchpanel



**TouchPanel** (menu Platform Misc Configuration), ` Setup+0x413 `, 2 B\.

BIOS help: Delay after applying power to TouchPanel device after VR Ramp delay has elapsed\.

Factory value: ` 68 `\.



*Type:*
null or integer between 0 and 1000 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.tpd4



**TPD4** (menu LPSS Configuration), ` Setup+0x24F `, 1 B\.

BIOS help: Enables/Disables the TPD4

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Provides the current Capability state of the security device

Factory value: ` "Deactivated" `\.

Values:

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

BIOS help: Selects TPM device: PTT or dTPM\. PTT - Enables PTT in SkuMgr dTPM 1\.2 - Disables PTT in SkuMgr Warning !  PTT/dTPM will be disabled and all data saved on it will be lost\.

Factory value: ` "PTT" `\.

Values:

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

BIOS help: Provides the current Capability state of the security device

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Provides current Ownership state\. ie: Owned or Unowned

Factory value: ` "Unowned" `\.

Values:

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

BIOS help: Enable/Disable Security Device\. NOTE: Your Computer will reboot during restart in order to change State of the Device\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Ras Active Time 1-586\.

Factory value: ` 9 `\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.trc



**tRC** (menu Custom Profile Control), ` Setup+0x3A4 `, 2 B\.

BIOS help: Min Active to Active/Refresh Delay Time (tRCmin) 1-586\.

Factory value: ` 15 `\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.trcd



**tRCD** (menu Custom Profile Control), ` Setup+0x394 `, 2 B\.

BIOS help: Row to Col Delay Range 1-38\.

Factory value: ` 3 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.trefi-value



**tREFI value** (menu Custom Profile Control), ` Setup+0x3AA `, 2 B\.

BIOS help: Maximum tREFI Time (Average Periodic Refresh Interval)\.

Factory value: ` 1 `\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.trfc



**tRFC** (menu Custom Profile Control), ` Setup+0x39C `, 2 B\.

BIOS help: Min Refresh Recovery Delay Time 1-9363\.

Factory value: ` 15 `\.



*Type:*
null or integer between 0 and 65535 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.trp



**tRP** (menu Custom Profile Control), ` Setup+0x396 `, 2 B\.

BIOS help: Ras Precharge Range 1-38\.

Factory value: ` 3 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.trrd



**tRRD** (menu Custom Profile Control), ` Setup+0x39E `, 2 B\.

BIOS help: Min Row Active to Row Active Delay Time 1-38\.

Factory value: ` 4 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.trt-revision



**TRT Revision** (menu Policy Configuration), ` Setup+0x467 `, 1 B\.

BIOS help: Select the TRT influence\.

Factory value: ` "Priority" `\.

Values:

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

BIOS help: Min Internal Read to Precharge Command Delay Time 1-38\.

Factory value: ` 4 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.turbo-mode



**Turbo Mode** (menu CPU Configuration), ` Setup+0x04A `, 1 B\.

Intel Turbo Boost: short-term frequency increase above base\.

BIOS help: Turbo Mode\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.turn-off-unused-pci-pcie-clocks



**Turn off unused PCI/PCIe clocks** (menu Enabled), ` Setup+0x494 `, 1 B\.

BIOS help: Disabled: all clocks turned on\. Enabled : clocks for empty PCI/PCIe slots will be turned off to save power\. Platform must be powered off for changes to take effect\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Select the ability to configure a TV Format

Factory value: ` "VBIOS default" `\.

Values:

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

BIOS help: Select the ability to configure a TV Minor Format

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Min Write Recovery Time Range 1-38\.

Factory value: ` 5 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.twtr



**tWTR** (menu Custom Profile Control), ` Setup+0x3A0 `, 2 B\.

BIOS help: Min Internal Write to Read Command Delay Time 1-38\.

Factory value: ` 3 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.uart0-controller



**UART0 Controller** (menu LPSS Configuration), ` Setup+0x247 `, 1 B\.

BIOS help: Enables/Disables the LPSS Controller

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enables/Disables the LPSS Controller

Factory value: ` "Disabled" `\.

Values:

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

Allows booting from UEFI boot loaders\.

BIOS help: This option Enables/Disables boot from the UEFI Devices\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.unpopulated-links



**Unpopulated Links** (menu PCI Express Settings), ` Setup+0x00F `, 1 B\.

What to do with ports that have no device attached\. (manual p\. 26)

BIOS help: In order to save power, software will disable unpopulated PCI Express links, if this option set to ‘Disable Link’\.

Factory value: ` "Keep Link ON" `\.

Values:

 - ` "Keep Link ON" ` = 0: keep the link powered
 - ` "Disabled" ` = 1: turn off to save power



*Type:*
null or one of “Keep Link ON”, “Disabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.urr-pci-express-root-port-1



**URR** (menu PCI Express Root Port 1), ` Setup+0x0AC `, 1 B\.

BIOS help: Enable or disable PCI Express Unsupported Request Reporting\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Unsupported Request Reporting\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Unsupported Request Reporting\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Unsupported Request Reporting\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Unsupported Request Reporting\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Unsupported Request Reporting\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Unsupported Request Reporting\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable or disable PCI Express Unsupported Request Reporting\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-2-0-controller-mode



**USB 2\.0 Controller Mode** (menu without title), ` UsbSupport+0x01E `, 1 B\.

BIOS help: Configures the USB 2\.0 controller in HiSpeed (480Mbps) or FullSpeed (12Mbps)\.

Factory value: ` "HiSpeed" `\.

Values:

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

Factory value: ` "Route to EHCI" `\.

Values:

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

Factory value: ` "Route to EHCI" `\.

Values:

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

Factory value: ` "Route to EHCI" `\.

Values:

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

Factory value: ` "Route to EHCI" `\.

Values:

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

Factory value: ` "Route to EHCI" `\.

Values:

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

Factory value: ` "Route to EHCI" `\.

Values:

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

Factory value: ` "Route to EHCI" `\.

Values:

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

Factory value: ` "Route to EHCI" `\.

Values:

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

Factory value: ` "Route to EHCI" `\.

Values:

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

Factory value: ` "Route to EHCI" `\.

Values:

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

Factory value: ` "Route to EHCI" `\.

Values:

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

Factory value: ` "Route to EHCI" `\.

Values:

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

Factory value: ` "Route to EHCI" `\.

Values:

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

Factory value: ` "Route to EHCI" `\.

Values:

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

Factory value: ` "Disabled" `\.

Values:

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

Factory value: ` "Disabled" `\.

Values:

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

Factory value: ` "Disabled" `\.

Values:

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

Factory value: ` "Disabled" `\.

Values:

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

Factory value: ` "Disabled" `\.

Values:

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

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: USB Camera option is applicable only for WhiteTipmountain1 and Sawtoothpeak with USB Camera Feature rework\.

Factory value: ` "Disabled" `\.

Values:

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

Whether AMT can be configured from a USB key\. (manual p\. 33)

BIOS help: Enable/Disable USB Configure function\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-mass-storage-driver-support



**USB Mass Storage Driver Support** (menu USB Configuration), ` UsbSupport+0x01F `, 1 B\.

USB disk driver in the BIOS\.

BIOS help: Enable/Disable USB Mass Storage Driver Support\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-port-0



**USB Port \#0** (menu USB Configuration), ` Setup+0x1A7 `, 1 B\.

BIOS help: Disable USB port\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: USB RTD3 support\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Disable USB port\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Disable USB port\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Disable USB port\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Disable USB port\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Disable USB port\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: USB RTD3 support\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Disable USB port\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Disable USB port\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Disable USB port\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Disable USB port\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Disable USB port\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Disable USB port\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Disable USB port\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Disable USB port\.

Factory value: ` "Enabled" `\.

Values:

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

Allows turning off individual USB ports 0-13 separately\. (manual p\. 46)

BIOS help: Control each of the USB ports (0~13) disabling\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-precondition



**USB Precondition** (menu USB Configuration), ` Setup+0x1A0 `, 1 B\.

Prepares the USB controller and ports in advance for faster device enumeration\. (manual p\. 46)

BIOS help: Precondition work on USB host controller and root ports for faster enumeration\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb-support-boot



**USB Support** (menu Boot), ` Setup+0x01C `, 1 B\.

BIOS help: If Disabled, all USB devices will NOT be available until after OS boot\. If Partial Initial, USB Mass Storage and specific USB port/device will NOT be available before OS boot\. If Enabled, all USB devices will be available in OS and Post\.

Factory value: ` "Partial Initial" `\.

Values:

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

BIOS help: USB Support Parameters

Factory value: ` "Enabled" `\.

Values:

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

Limit for control, bulk and interrupt transfers\. (manual p\. 35)

BIOS help: The time-out value for Control, Bulk, and Interrupt transfers\.

Factory value: ` "20 sec" `\.

Values:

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

USB may wake the machine from hibernation S4\. (manual p\. 44)

BIOS help: Enable or disable USB to wake the system from S4\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb3-0-support



**USB3\.0 Support** (menu USB Configuration), ` UsbSupport+0x01A `, 1 B\.

USB 3\.0 (xHCI) support in the BIOS\. (manual p\. 35)

BIOS help: Enable/Disable USB3\.0 (XHCI) Controller support\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.usb30-port-0



**USB30 Port \#0** (menu USB Configuration), ` Setup+0x1B5 `, 1 B\.

BIOS help: Disable USB30 port\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Disable USB30 port\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Disable USB30 port\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Disable USB30 port\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Disable USB30 port\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Disable USB30 port\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable Watchdog Timer operation for ICC\. If enabled, Watchdog Timer will be started after ICC-related changes\. This timer detects platform instability caused by wrong clock settings\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Enable: User provided power weights, scalue factor, and channel power floor values are used\. Disable: BIOS sets power weights, scalue factor, and channel power floor values based on DIMMs present in system\.

Factory value: ` "Disabled" `\.

Values:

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

Whether other cards should watch writes to the VGA palette (only for old capture cards)\. (manual p\. 25)

BIOS help: Enables or Disables VGA Palette Registers Snooping\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.vga-support



**VGA Support** (menu Boot), ` Setup+0x01B `, 1 B\.

BIOS help: If Auto, only install Legacy OpRom with Legacy OS and logo would NOT be shown during post\. Efi driver will still be installed with EFI OS\.

Factory value: ` "EFI Driver" `\.

Values:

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

BIOS help: Enable or disable Virtual Temperature Sensor (VTS)\.

Factory value: ` "Disabled" `\.

Values:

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

BIOS help: Number of margin steps \[1…255] during Preset Search\.

Factory value: ` 2 `\.



*Type:*
null or integer between 1 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.voltage-start-margin



**Voltage Start Margin** (menu NB PCIe Configuration), ` Setup+0x2CE `, 1 B\.

BIOS help: The starting value \[4…255] for the backward margin search\.

Factory value: ` 20 `\.



*Type:*
null or integer between 4 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.vr-current-value



**VR Current value** (menu CPU Configuration), ` Setup+0x042 `, 2 B\.

BIOS help: Voltage Regulator Current Limit\.0 means AUTO\.

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 8191 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.vr-current-value-lock



**VR Current value lock** (menu CPU Configuration), ` Setup+0x041 `, 1 B\.

BIOS help: Locks VR Current value from further writes until a reset\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Enable/Disabl VR Thermal Device\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Delay between subsequent VR ramp ups if they are all Turn ON at the same time

Factory value: ` 16 `\.



*Type:*
null or integer between 0 and 100 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.vr-staggering-delay



**VR Staggering delay** (menu Platform Misc Configuration), ` Setup+0x401 `, 2 B\.

BIOS help: Delay between subsequent VR power on to avoid current spike

Factory value: ` 10 `\.



*Type:*
null or integer between 0 and 100 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.vt-d



**VT-d** (menu System Agent (SA) Configuration), ` Setup+0x313 `, 1 B\.

Intel VT-d (IOMMU) for passing devices to virtual machines and DMA protection\. (manual p\. 40)

BIOS help: Check to enable VT-d function on MCH\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.vt-utf8-combo-key-support-0x47f



**VT-UTF8 Combo Key Support** (menu without title), ` Setup+0x47F `, 1 B\.

BIOS help: Enable VT-UTF8 Combination Key Support for ANSI/VT100 terminals

Factory value: true\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.vt-utf8-combo-key-support-com0



**VT-UTF8 Combo Key Support** (menu COM0), ` Setup+0x47E `, 1 B\.

BIOS help: Enable VT-UTF8 Combination Key Support for ANSI/VT100 terminals

Factory value: true\.



*Type:*
null or boolean



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.wa-gpio



**WA GPIO** (menu Platform Misc Configuration), ` Setup+0x41E `, 1 B\.

BIOS help: Steal RTD3 GPIO 77 from SDHC device and use for a PCIE slot\.

Factory value: ` "Disabled" `\.

Values:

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

Wake from sleep via LAN1\. (manual p\. 44)

BIOS help: Enable or disable integrated LAN to wake the system\. (The Wake On LAN cannot be disabled if ME is on at Sx state\.)

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.wake-system-with-dynamic-time



**Wake system with Dynamic Time** (menu S5 RTC Wake Settings), ` Setup+0x02D `, 1 B\.

Wake from S5 after a given number of minutes since power-off\.

BIOS help: Enable or disable System wake on alarm event\. When enabled, System will wake on the current time + Increase minute(s)

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.wake-system-with-fixed-time



**Wake system with Fixed Time** (menu S5 RTC Wake Settings), ` Setup+0x02C `, 1 B\.

Wake from the off state (S5) by the RTC at a fixed time (day/hour/minute/second)\. (manual p\. 29)

BIOS help: Enable or disable System wake on alarm event\. When enabled, System will wake on the hr::min::sec specified

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.wake-up-day



**Wake up Day** (menu S5 RTC Wake Settings), ` Setup+0x02E `, 1 B\.

BIOS help: Select 0 for daily system wake up 1-31 for which day of the month that you would like the system to wake up

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 31 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.wake-up-hour



**Wake up hour** (menu S5 RTC Wake Settings), ` Setup+0x02F `, 1 B\.

BIOS help: select 0-23 For example enter 3 for 3am and 15 for 3pm

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 23 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.wake-up-minute



**Wake up minute** (menu S5 RTC Wake Settings), ` Setup+0x030 `, 1 B\.

BIOS help: 0 - 59

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 59 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.wake-up-minute-increase



**Wake up minute increase** (menu S5 RTC Wake Settings), ` Setup+0x032 `, 1 B\.

BIOS help: 1 - 5

Factory value: ` 1 `\.



*Type:*
null or integer between 1 and 5 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.wake-up-second



**Wake up second** (menu S5 RTC Wake Settings), ` Setup+0x031 `, 1 B\.

BIOS help: 0 - 59

Factory value: ` 0 `\.



*Type:*
null or integer between 0 and 59 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.warm-budget-ch0-dimm0



**Warm Budget Ch0 Dimm0** (menu Memory Thermal Reporting), ` Setup+0x36E `, 1 B\.

BIOS help: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Factory value: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.warm-budget-ch0-dimm1



**Warm Budget Ch0 Dimm1** (menu Memory Thermal Reporting), ` Setup+0x36F `, 1 B\.

BIOS help: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Factory value: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.warm-budget-ch1-dimm0



**Warm Budget Ch1 Dimm0** (menu Memory Thermal Reporting), ` Setup+0x370 `, 1 B\.

BIOS help: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Factory value: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.warm-budget-ch1-dimm1



**Warm Budget Ch1 Dimm1** (menu Memory Thermal Reporting), ` Setup+0x371 `, 1 B\.

BIOS help: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Factory value: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.warm-threshold-ch0-dimm0-0x366



**Warm Threshold Ch0 Dimm0** (menu Memory Thermal Reporting), ` Setup+0x366 `, 1 B\.

BIOS help: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Factory value: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.warm-threshold-ch0-dimm0-0x367



**Warm Threshold Ch0 Dimm0** (menu Memory Thermal Reporting), ` Setup+0x367 `, 1 B\.

BIOS help: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Factory value: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.warm-threshold-ch1-dimm0-0x368



**Warm Threshold Ch1 Dimm0** (menu Memory Thermal Reporting), ` Setup+0x368 `, 1 B\.

BIOS help: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Factory value: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.warm-threshold-ch1-dimm0-0x369



**Warm Threshold Ch1 Dimm0** (menu Memory Thermal Reporting), ` Setup+0x369 `, 1 B\.

BIOS help: Range\[0;255]=\[0;31\.875] in W, (255= 31\.875W= Def)

Factory value: ` 255 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.watchdog



**WatchDog** (menu AMT Configuration), ` Setup+0x3E1 `, 1 B\.

AMT watchdog that monitors the start of the BIOS and the OS\. (manual p\. 34)

BIOS help: Enable/Disable WatchDog Timer\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.write-energy-ch0dimm0



**Write Energy Ch0Dimm0** (menu Dram Power Meter), ` Setup+0x37F `, 1 B\.

BIOS help: Write Energy Contribution, range\[255;0]\.

Factory value: ` 221 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.write-energy-ch0dimm1



**Write Energy Ch0Dimm1** (menu Dram Power Meter), ` Setup+0x37E `, 1 B\.

BIOS help: Write Energy Contribution, range\[255;0]\.

Factory value: ` 221 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.write-energy-ch1dimm0



**Write Energy Ch1Dimm0** (menu Dram Power Meter), ` Setup+0x389 `, 1 B\.

BIOS help: Write Energy Contribution, range\[255;0]\.

Factory value: ` 221 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.write-energy-ch1dimm1



**Write Energy Ch1Dimm1** (menu Dram Power Meter), ` Setup+0x388 `, 1 B\.

BIOS help: Write Energy Contribution, range\[255;0]\.

Factory value: ` 221 `\.



*Type:*
null or integer between 0 and 255 (both inclusive)



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.xhci-hand-off



**XHCI Hand-off** (menu USB Configuration), ` UsbSupport+0x01B `, 1 B\.

The BIOS hands the xHCI controller to the OS even without being asked (workaround for OSes without support)\. (manual p\. 35)

BIOS help: This is a workaround for OSes without XHCI hand-off support\. The XHCI ownership change should be claimed by XHCI driver\.

Factory value: ` "Enabled" `\.

Values:

 - ` "Disabled" ` = 0: off
 - ` "Enabled" ` = 1: on



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.xhci-mode



**XHCI Mode** (menu USB Configuration), ` Setup+0x1A1 `, 1 B\.

Mode of the USB 3\.0 (xHCI) controller and routing of ports between EHCI and xHCI\. (manual p\. 46)

BIOS help: Mode of operation of xHCI controller\.

Factory value: ` "Auto" `\.

Values:

 - ` "Disabled" ` = 0: EHCI only, USB 3\.0 does not work
 - ` "Enabled" ` = 1: everything via xHCI from power-on
 - ` "Auto" ` = 2: the BIOS switches the ports to xHCI when the OS asks
 - ` "Smart Auto" ` = 3: per previous OS state
 - ` "Manual" ` = 4: manual pin routing



*Type:*
null or one of “Disabled”, “Enabled”, “Auto”, “Smart Auto”, “Manual”



*Default:*

```nix
null
```



## ark1550\.bios\.settings\.xhci-pre-boot-driver



**XHCI Pre-Boot Driver** (menu USB Configuration), ` Setup+0x1BB `, 1 B\.

BIOS help: Enable or disable XHCI Pre-Boot Driver support\.

Factory value: ` "Enabled" `\.

Values:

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

BIOS help: Zero Power ODD option is applicable only for WhiteTipmountain1 with ZPODD Feature rework\.

Factory value: ` "Disabled" `\.

Values:

 - ` "Disabled" ` = 0
 - ` "Enabled" ` = 1



*Type:*
null or one of “Disabled”, “Enabled”



*Default:*

```nix
null
```



## ark1550\.bios\.versions



Firmware versions (directories in bios/versions) the settings are written on\.
Option types and docs come from the first one; every other listed version must
have the same layout (variable, offset, values) for each option that is set,
otherwise evaluation fails\. ` ark-bios ` writes nothing on firmware not listed\.



*Type:*
non-empty (list of (one of “mio5271-v110”, “mio5271-v112”))



*Default:*

```nix
[
  "mio5271-v110"
  "mio5271-v112"
]
```


