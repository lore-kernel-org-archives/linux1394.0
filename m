Message-ID: <20040218015400.46520.qmail@web21412.mail.yahoo.com>
From: Secure Z <securez1984@yahoo.com>
Subject: Re: External Firewire Disk Drive Fails to Be Seen on Latest ieee1394 Drivers
In-Reply-To: <20040217142435.GA457@phunnypharm.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="0-1364067076-1077069240=:46165"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 18 19:55:02 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

--0-1364067076-1077069240=:46165
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Ben,

I've just did you're attached suggestion to no avail.

dmesg output
ohci1394: $Rev: 1131 $ Ben Collins
<bcollins@debian.org>
ohci1394: fw-host0: Set PHY Reg timeout
[0xffffffff/0x00004000/100]
ohci1394: fw-host0: Runaway loop while stopping
context: ...
ohci1394: fw-host0: Runaway loop while stopping
context: ...
ohci1394: fw-host0: Runaway loop while stopping
context: ...
ohci1394: fw-host0: Runaway loop while stopping
context: ...
ohci1394: fw-host0: OHCI-1394 165.165 (PCI): IRQ=[11] 
MMIO=[30000800-30000fff]  Max Packet=[65536]
sbp2: $Rev: 1130 $ Ben Collins <bcollins@debian.org>
raw1394: /dev/raw1394 device initialized
ohci1394: fw-host0: Set PHY Reg timeout
[0xffffffff/0x00004000/100]

messages file
Feb 17 16:05:22 noone ieee1394: Starting FireWire...
Feb 17 16:05:22 noone ieee1394: FATAL: Module scsi_mod
already in kernel.
Feb 17 16:05:22 noone kernel: ohci1394: $Rev: 1131 $
Ben Collins <bcollins@debian.org>
Feb 17 16:05:22 noone kernel: ohci1394: fw-host0: Set
PHY Reg timeout [0xffffffff/0x00004000/100]
Feb 17 16:05:22 noone kernel: ohci1394: fw-host0:
Runaway loop while stopping context: ...
Feb 17 16:05:22 noone last message repeated 3 times
Feb 17 16:05:22 noone kernel: ohci1394: fw-host0:
OHCI-1394 165.165 (PCI): IRQ=[11] 
MMIO=[30000800-30000fff]  Max Packet=[65536]
Feb 17 16:05:22 noone kernel: sbp2: $Rev: 1130 $ Ben
Collins <bcollins@debian.org>
Feb 17 16:05:22 noone kernel: raw1394: /dev/raw1394
device initialized
Feb 17 16:05:22 noone ieee1394: ...you can use the
device(s) now
Feb 17 16:05:22 noone rc: Starting ieee1394: 
succeeded
Feb 17 16:05:23 noone kernel: ohci1394: fw-host0: Set
PHY Reg timeout [0xffffffff/0x00004000/100]

This afternoon I have compiled the latest kernel
release, 2.6.3-rc4, with and without today's SVN
snapshot of the ieee1394 drivers. The attached files
for dmesg output and message files both show the same
resulting errors.

I am loading the modules in the correct order?

# cat /etc/init.d/ieee1394
#!/bin/bash
#
# init script to initialize and deinitialize the
firewire (ieee1394) interfaces
#
# I have found this script on the mandrake site:
# http://www.mandrakeuser.org/docs/hardware/1394.txt
#
# I put me as the author, because there was no author
tag and I probably will
# make some changes. All credits go to the mandrake
team for there well done
# support sites, which enabled me to use an external
hard disk connected
# through an ieee1394 interface in less than 5
minutes!
#
# @author  patrick.ohnewein (AT lugbz DOT org)
# @version 1.0, 2002-12-01 - added status
functionality
# @version 1.0, 2002-11-29
#
 
case "$1" in
    start)
    echo -n "Starting FireWire..."
    /sbin/modprobe scsi_mod
    /sbin/modprobe ieee1394
    /sbin/modprobe ohci1394
    /sbin/modprobe sbp2
    /sbin/modprobe raw1394
    /sbin/modprobe sd_mod
    echo "...you can use the device(s) now"
    ;;
    stop)
    echo -n "Stopping FireWire..."
    /sbin/modprobe -r sd_mod
    /sbin/modprobe -r raw1394
    /sbin/modprobe -r sbp2
    /sbin/modprobe -r ohci1394
    /sbin/modprobe -r ieee1394
    /sbin/modprobe -r scsi_mod
    echo "...you can remove device(s) now"
    ;;
    restart)
    echo "Restarting FireWire"
    /sbin/modprobe -r sd_mod
    /sbin/modprobe -r raw1394
    /sbin/modprobe -r sbp2
    /sbin/modprobe -r ohci1394
    /sbin/modprobe -r ieee1394
    /sbin/modprobe -r scsi_mod
    /sbin/modprobe scsi_mod
    /sbin/modprobe ieee1394
    /sbin/modprobe ohci1394
    /sbin/modprobe sbp2
    /sbin/modprobe raw1394
    /sbin/modprobe sd_mod
    ;;
    status)
    echo -n "Checking FireWire state..."
    lsmod | grep ieee1394 >/dev/null 2>&1
    if [ $? -eq 0 ]; then
        echo "  It's up and active!"
    else
        echo "  Seams not running."
    fi
    ;;
    *)
    echo "Usage: $0 {start|stop|restart|status}"
    exit 1
    ;;
esac

ls -l /etc/*/*ieee1394*
/etc/init.d/ieee1394
/etc/rc0.d/K99ieee1394 -> /etc/rc.d/init.d/ieee1394
/etc/rc1.d/K99ieee1394 -> /etc/rc.d/init.d/ieee1394
/etc/rc2.d/S99ieee1394 -> /etc/rc.d/init.d/ieee1394
/etc/rc3.d/S99ieee1394 -> /etc/rc.d/init.d/ieee1394
/etc/rc4.d/S99ieee1394 -> /etc/rc.d/init.d/ieee1394
/etc/rc5.d/S99ieee1394 -> /etc/rc.d/init.d/ieee1394
/etc/rc6.d/K99ieee1394 -> /etc/rc.d/init.d/ieee1394

# lsmod
Module                  Size  Used by
sg                     34464  0
snd_pcm_oss            53668  0
snd_mixer_oss          20480  1 snd_pcm_oss
snd_intel8x0           32644  0
snd_ac97_codec         61828  1 snd_intel8x0
snd_pcm                99492  2
snd_pcm_oss,snd_intel8x0
snd_timer              26500  1 snd_pcm
snd_page_alloc         12420  2 snd_intel8x0,snd_pcm
snd_mpu401_uart         7936  1 snd_intel8x0
snd_rawmidi            25376  1 snd_mpu401_uart
snd_seq_device          8584  1 snd_rawmidi
snd                    55524  9
snd_pcm_oss,snd_mixer_oss,snd_intel8x0,snd_ac97_codec,snd_pcm,snd_timer,snd_mpu401_uart,snd_rawmidi,snd_seq_device
soundcore               9952  1 snd
sd_mod                 14240  0
raw1394                33516  0
sbp2                   25224  0
ohci1394               35716  0
ieee1394              313656  3 raw1394,sbp2,ohci1394
parport_pc             22952  0
lp                     10308  0
parport                28640  2 parport_pc,lp
irda                  202560  0
autofs                 17152  0
orinoco_cs              9352  1
orinoco                43404  1 orinoco_cs
hermes                  8704  2 orinoco_cs,orinoco
ds                     16132  7 orinoco_cs
yenta_socket           17024  1
pcmcia_core            70112  3
orinoco_cs,ds,yenta_socket
e100                   61832  0
microcode               7072  0
ide_scsi               15236  1
ide_cd                 41604  0
sr_mod                 17060  1
scsi_mod               77868  5
sg,sd_mod,sbp2,ide_scsi,sr_mod
cdrom                  38816  2 ide_cd,sr_mod
rtc                    13112  0
hid                    32960  0

# lspci
00:00.0 Host bridge: Intel Corp. 82845 845 (Brookdale)
Chipset Host Bridge (rev 04)
00:01.0 PCI bridge: Intel Corp. 82845 845 (Brookdale)
Chipset AGP Bridge (rev 04)
00:1d.0 USB Controller: Intel Corp. 82801CA/CAM USB
(Hub #1) (rev 02)
00:1d.1 USB Controller: Intel Corp. 82801CA/CAM USB
(Hub #2) (rev 02)
00:1d.2 USB Controller: Intel Corp. 82801CA/CAM USB
(Hub #3) (rev 02)
00:1e.0 PCI bridge: Intel Corp. 82801BAM/CAM PCI
Bridge (rev 42)
00:1f.0 ISA bridge: Intel Corp. 82801CAM ISA Bridge
(LPC) (rev 02)
00:1f.1 IDE interface: Intel Corp. 82801CAM IDE U100
(rev 02)
00:1f.5 Multimedia audio controller: Intel Corp.
82801CA/CAM AC'97 Audio Controller (rev 02)
00:1f.6 Modem: Intel Corp. 82801CA/CAM AC'97 Modem
Controller (rev 02)
01:00.0 VGA compatible controller: nVidia Corporation
NV17 [GeForce4 440 Go] (rev a3)
02:07.0 FireWire (IEEE 1394): Texas Instruments
TSB43AB22/A IEEE-1394a-2000 Controller (PHY/Link)
02:08.0 Ethernet controller: Intel Corp. 82801CAM
(ICH3) PRO/100 VE (LOM) Ethernet Controller (rev 42)
02:0a.0 CardBus bridge: Texas Instruments PCI1410 PC
card Cardbus Controller (rev 01)
02:0b.0 CardBus bridge: Toshiba America Info Systems
ToPIC95 PCI to Cardbus Bridge with ZV Support (rev 32)
02:0b.1 CardBus bridge: Toshiba America Info Systems
ToPIC95 PCI to Cardbus Bridge with ZV Support (rev 32)
02:0c.0 System peripheral: Toshiba America Info
Systems TC6371AF SmartMedia Controller (rev 03)
02:0d.0 System peripheral: Toshiba America Info
Systems SD TypA Controller (rev 03)

The external Firewire drive and enclosure are on the
ieee1394.org Hardware compatibility list (ADS Tech
DLX-185).

--- Ben Collins <bcollins@debian.org> wrote:
> On Tue, Feb 17, 2004 at 06:16:48AM -0800, Secure Z
> wrote:
> > Good Day Ben,
> > 
> > This is a Toshiba Satellite 5105 S501 laptop, so
> it
> > doesn't have another card slot. ;-)
> 
> Are you sure that the toshiba has fully initialized
> the firewire host?
> If you have a dual boot, you could try booting
> windows first, then
> softboot into linux.
> 
> -- 
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/
> WatchGuard - http://www.watchguard.com/

How can I help to solve this problem?

Thanks for your help
Secure Z


__________________________________
Do you Yahoo!?
Yahoo! Finance: Get your refund fast by filing online.
http://taxes.yahoo.com/filing.html
--0-1364067076-1077069240=:46165
Content-Type: text/plain; name="config.txt"
Content-Disposition: inline; filename="config.txt"
Content-Description: config.txt

#
# Automatically generated make config: don't edit
#
CONFIG_X86=y
CONFIG_MMU=y
CONFIG_UID16=y
CONFIG_GENERIC_ISA_DMA=y

#
# Code maturity level options
#
CONFIG_EXPERIMENTAL=y
CONFIG_CLEAN_COMPILE=y
CONFIG_STANDALONE=y
CONFIG_BROKEN_ON_SMP=y

#
# General setup
#
CONFIG_SWAP=y
CONFIG_SYSVIPC=y
CONFIG_BSD_PROCESS_ACCT=y
CONFIG_SYSCTL=y
CONFIG_LOG_BUF_SHIFT=14
# CONFIG_IKCONFIG is not set
# CONFIG_EMBEDDED is not set
CONFIG_KALLSYMS=y
CONFIG_FUTEX=y
CONFIG_EPOLL=y
CONFIG_IOSCHED_NOOP=y
CONFIG_IOSCHED_AS=y
CONFIG_IOSCHED_DEADLINE=y
# CONFIG_CC_OPTIMIZE_FOR_SIZE is not set

#
# Loadable module support
#
CONFIG_MODULES=y
CONFIG_MODULE_UNLOAD=y
# CONFIG_MODULE_FORCE_UNLOAD is not set
CONFIG_OBSOLETE_MODPARM=y
CONFIG_MODVERSIONS=y
CONFIG_KMOD=y

#
# Processor type and features
#
CONFIG_X86_PC=y
# CONFIG_X86_VOYAGER is not set
# CONFIG_X86_NUMAQ is not set
# CONFIG_X86_SUMMIT is not set
# CONFIG_X86_BIGSMP is not set
# CONFIG_X86_VISWS is not set
# CONFIG_X86_GENERICARCH is not set
# CONFIG_X86_ES7000 is not set
# CONFIG_M386 is not set
# CONFIG_M486 is not set
# CONFIG_M586 is not set
# CONFIG_M586TSC is not set
# CONFIG_M586MMX is not set
# CONFIG_M686 is not set
# CONFIG_MPENTIUMII is not set
# CONFIG_MPENTIUMIII is not set
CONFIG_MPENTIUM4=y
# CONFIG_MK6 is not set
# CONFIG_MK7 is not set
# CONFIG_MK8 is not set
# CONFIG_MELAN is not set
# CONFIG_MCRUSOE is not set
# CONFIG_MWINCHIPC6 is not set
# CONFIG_MWINCHIP2 is not set
# CONFIG_MWINCHIP3D is not set
# CONFIG_MCYRIXIII is not set
# CONFIG_MVIAC3_2 is not set
# CONFIG_X86_GENERIC is not set
CONFIG_X86_CMPXCHG=y
CONFIG_X86_XADD=y
CONFIG_X86_L1_CACHE_SHIFT=7
CONFIG_RWSEM_XCHGADD_ALGORITHM=y
CONFIG_X86_WP_WORKS_OK=y
CONFIG_X86_INVLPG=y
CONFIG_X86_BSWAP=y
CONFIG_X86_POPAD_OK=y
CONFIG_X86_GOOD_APIC=y
CONFIG_X86_INTEL_USERCOPY=y
CONFIG_X86_USE_PPRO_CHECKSUM=y
# CONFIG_HPET_TIMER is not set
# CONFIG_HPET_EMULATE_RTC is not set
# CONFIG_SMP is not set
CONFIG_PREEMPT=y
CONFIG_X86_UP_APIC=y
CONFIG_X86_UP_IOAPIC=y
CONFIG_X86_LOCAL_APIC=y
CONFIG_X86_IO_APIC=y
CONFIG_X86_TSC=y
CONFIG_X86_MCE=y
CONFIG_X86_MCE_NONFATAL=y
CONFIG_X86_MCE_P4THERMAL=y
CONFIG_TOSHIBA=y
# CONFIG_I8K is not set
CONFIG_MICROCODE=m
CONFIG_X86_MSR=m
CONFIG_X86_CPUID=m
# CONFIG_EDD is not set
CONFIG_NOHIGHMEM=y
# CONFIG_HIGHMEM4G is not set
# CONFIG_HIGHMEM64G is not set
# CONFIG_MATH_EMULATION is not set
CONFIG_MTRR=y
# CONFIG_EFI is not set
CONFIG_HAVE_DEC_LOCK=y

#
# Power management options (ACPI, APM)
#
CONFIG_PM=y
CONFIG_SOFTWARE_SUSPEND=y
# CONFIG_PM_DISK is not set

#
# ACPI (Advanced Configuration and Power Interface) Support
#
CONFIG_ACPI=y
CONFIG_ACPI_BOOT=y
CONFIG_ACPI_INTERPRETER=y
CONFIG_ACPI_SLEEP=y
CONFIG_ACPI_SLEEP_PROC_FS=y
CONFIG_ACPI_AC=y
CONFIG_ACPI_BATTERY=y
CONFIG_ACPI_BUTTON=y
CONFIG_ACPI_FAN=y
CONFIG_ACPI_PROCESSOR=y
CONFIG_ACPI_THERMAL=y
# CONFIG_ACPI_ASUS is not set
CONFIG_ACPI_TOSHIBA=y
# CONFIG_ACPI_DEBUG is not set
CONFIG_ACPI_BUS=y
CONFIG_ACPI_EC=y
CONFIG_ACPI_POWER=y
CONFIG_ACPI_PCI=y
CONFIG_ACPI_SYSTEM=y
CONFIG_ACPI_RELAXED_AML=y

#
# APM (Advanced Power Management) BIOS Support
#
# CONFIG_APM is not set

#
# CPU Frequency scaling
#
CONFIG_CPU_FREQ=y
# CONFIG_CPU_FREQ_PROC_INTF is not set
CONFIG_CPU_FREQ_DEFAULT_GOV_PERFORMANCE=y
# CONFIG_CPU_FREQ_DEFAULT_GOV_USERSPACE is not set
CONFIG_CPU_FREQ_GOV_PERFORMANCE=y
# CONFIG_CPU_FREQ_GOV_POWERSAVE is not set
# CONFIG_CPU_FREQ_GOV_USERSPACE is not set
CONFIG_CPU_FREQ_TABLE=y

#
# CPUFreq processor drivers
#
CONFIG_X86_ACPI_CPUFREQ=m
# CONFIG_X86_ACPI_CPUFREQ_PROC_INTF is not set
# CONFIG_X86_POWERNOW_K6 is not set
# CONFIG_X86_POWERNOW_K7 is not set
# CONFIG_X86_POWERNOW_K8 is not set
# CONFIG_X86_GX_SUSPMOD is not set
CONFIG_X86_SPEEDSTEP_CENTRINO=m
CONFIG_X86_SPEEDSTEP_ICH=m
# CONFIG_X86_SPEEDSTEP_SMI is not set
CONFIG_X86_P4_CLOCKMOD=m
CONFIG_X86_SPEEDSTEP_LIB=m
# CONFIG_X86_LONGRUN is not set
# CONFIG_X86_LONGHAUL is not set

#
# Bus options (PCI, PCMCIA, EISA, MCA, ISA)
#
CONFIG_PCI=y
# CONFIG_PCI_GOBIOS is not set
# CONFIG_PCI_GODIRECT is not set
CONFIG_PCI_GOANY=y
CONFIG_PCI_BIOS=y
CONFIG_PCI_DIRECT=y
# CONFIG_PCI_USE_VECTOR is not set
CONFIG_PCI_LEGACY_PROC=y
CONFIG_PCI_NAMES=y
CONFIG_ISA=y
CONFIG_EISA=y
# CONFIG_EISA_VLB_PRIMING is not set
CONFIG_EISA_PCI_EISA=y
CONFIG_EISA_VIRTUAL_ROOT=y
CONFIG_EISA_NAMES=y
# CONFIG_MCA is not set
# CONFIG_SCx200 is not set
CONFIG_HOTPLUG=y

#
# PCMCIA/CardBus support
#
CONFIG_PCMCIA=m
CONFIG_YENTA=m
CONFIG_CARDBUS=y
CONFIG_I82092=m
CONFIG_I82365=m
# CONFIG_TCIC is not set
CONFIG_PCMCIA_PROBE=y

#
# PCI Hotplug Support
#
# CONFIG_HOTPLUG_PCI is not set

#
# Executable file formats
#
CONFIG_BINFMT_ELF=y
CONFIG_BINFMT_AOUT=y
CONFIG_BINFMT_MISC=y

#
# Device Drivers
#

#
# Generic Driver Options
#
CONFIG_FW_LOADER=m

#
# Memory Technology Devices (MTD)
#
# CONFIG_MTD is not set

#
# Parallel port support
#
CONFIG_PARPORT=m
CONFIG_PARPORT_PC=m
CONFIG_PARPORT_PC_CML1=m
# CONFIG_PARPORT_SERIAL is not set
# CONFIG_PARPORT_PC_FIFO is not set
# CONFIG_PARPORT_PC_SUPERIO is not set
# CONFIG_PARPORT_PC_PCMCIA is not set
# CONFIG_PARPORT_OTHER is not set
# CONFIG_PARPORT_1284 is not set

#
# Plug and Play support
#
CONFIG_PNP=y
# CONFIG_PNP_DEBUG is not set

#
# Protocols
#
CONFIG_ISAPNP=y
# CONFIG_PNPBIOS is not set

#
# Block devices
#
CONFIG_BLK_DEV_FD=m
# CONFIG_BLK_DEV_XD is not set
# CONFIG_PARIDE is not set
# CONFIG_BLK_CPQ_DA is not set
# CONFIG_BLK_CPQ_CISS_DA is not set
# CONFIG_BLK_DEV_DAC960 is not set
# CONFIG_BLK_DEV_UMEM is not set
CONFIG_BLK_DEV_LOOP=y
CONFIG_BLK_DEV_CRYPTOLOOP=m
CONFIG_BLK_DEV_NBD=y
# CONFIG_BLK_DEV_RAM is not set
# CONFIG_BLK_DEV_INITRD is not set
# CONFIG_LBD is not set

#
# ATA/ATAPI/MFM/RLL support
#
CONFIG_IDE=y
CONFIG_BLK_DEV_IDE=y

#
# Please see Documentation/ide.txt for help/info on IDE drives
#
# CONFIG_BLK_DEV_HD_IDE is not set
CONFIG_BLK_DEV_IDEDISK=y
# CONFIG_IDEDISK_MULTI_MODE is not set
# CONFIG_IDEDISK_STROKE is not set
CONFIG_BLK_DEV_IDECS=m
CONFIG_BLK_DEV_IDECD=m
# CONFIG_BLK_DEV_IDETAPE is not set
CONFIG_BLK_DEV_IDEFLOPPY=m
CONFIG_BLK_DEV_IDESCSI=m
# CONFIG_IDE_TASK_IOCTL is not set
CONFIG_IDE_TASKFILE_IO=y

#
# IDE chipset support/bugfixes
#
CONFIG_IDE_GENERIC=y
CONFIG_BLK_DEV_CMD640=y
# CONFIG_BLK_DEV_CMD640_ENHANCED is not set
# CONFIG_BLK_DEV_IDEPNP is not set
CONFIG_BLK_DEV_IDEPCI=y
CONFIG_IDEPCI_SHARE_IRQ=y
# CONFIG_BLK_DEV_OFFBOARD is not set
CONFIG_BLK_DEV_GENERIC=y
# CONFIG_BLK_DEV_OPTI621 is not set
# CONFIG_BLK_DEV_RZ1000 is not set
CONFIG_BLK_DEV_IDEDMA_PCI=y
# CONFIG_BLK_DEV_IDEDMA_FORCED is not set
CONFIG_IDEDMA_PCI_AUTO=y
# CONFIG_IDEDMA_ONLYDISK is not set
CONFIG_BLK_DEV_ADMA=y
# CONFIG_BLK_DEV_AEC62XX is not set
# CONFIG_BLK_DEV_ALI15X3 is not set
# CONFIG_BLK_DEV_AMD74XX is not set
# CONFIG_BLK_DEV_CMD64X is not set
# CONFIG_BLK_DEV_TRIFLEX is not set
# CONFIG_BLK_DEV_CY82C693 is not set
# CONFIG_BLK_DEV_CS5520 is not set
# CONFIG_BLK_DEV_CS5530 is not set
# CONFIG_BLK_DEV_HPT34X is not set
# CONFIG_BLK_DEV_HPT366 is not set
# CONFIG_BLK_DEV_SC1200 is not set
CONFIG_BLK_DEV_PIIX=y
# CONFIG_BLK_DEV_NS87415 is not set
# CONFIG_BLK_DEV_PDC202XX_OLD is not set
# CONFIG_BLK_DEV_PDC202XX_NEW is not set
# CONFIG_BLK_DEV_SVWKS is not set
# CONFIG_BLK_DEV_SIIMAGE is not set
# CONFIG_BLK_DEV_SIS5513 is not set
# CONFIG_BLK_DEV_SLC90E66 is not set
# CONFIG_BLK_DEV_TRM290 is not set
# CONFIG_BLK_DEV_VIA82CXXX is not set
# CONFIG_IDE_CHIPSETS is not set
CONFIG_BLK_DEV_IDEDMA=y
# CONFIG_IDEDMA_IVB is not set
CONFIG_IDEDMA_AUTO=y
# CONFIG_DMA_NONPCI is not set
# CONFIG_BLK_DEV_HD is not set

#
# SCSI device support
#
CONFIG_SCSI=m
CONFIG_SCSI_PROC_FS=y

#
# SCSI support type (disk, tape, CD-ROM)
#
CONFIG_BLK_DEV_SD=m
# CONFIG_CHR_DEV_ST is not set
# CONFIG_CHR_DEV_OSST is not set
CONFIG_BLK_DEV_SR=m
CONFIG_BLK_DEV_SR_VENDOR=y
CONFIG_CHR_DEV_SG=m

#
# Some SCSI devices (e.g. CD jukebox) support multiple LUNs
#
CONFIG_SCSI_MULTI_LUN=y
CONFIG_SCSI_REPORT_LUNS=y
# CONFIG_SCSI_CONSTANTS is not set
# CONFIG_SCSI_LOGGING is not set

#
# SCSI low-level drivers
#
# CONFIG_BLK_DEV_3W_XXXX_RAID is not set
# CONFIG_SCSI_7000FASST is not set
# CONFIG_SCSI_ACARD is not set
# CONFIG_SCSI_AHA152X is not set
# CONFIG_SCSI_AHA1542 is not set
# CONFIG_SCSI_AHA1740 is not set
# CONFIG_SCSI_AACRAID is not set
# CONFIG_SCSI_AIC7XXX is not set
# CONFIG_SCSI_AIC7XXX_OLD is not set
# CONFIG_SCSI_AIC79XX is not set
# CONFIG_SCSI_ADVANSYS is not set
# CONFIG_SCSI_IN2000 is not set
# CONFIG_SCSI_MEGARAID is not set
CONFIG_SCSI_SATA=y
# CONFIG_SCSI_SATA_SVW is not set
CONFIG_SCSI_ATA_PIIX=y
# CONFIG_SCSI_SATA_PROMISE is not set
# CONFIG_SCSI_SATA_VIA is not set
# CONFIG_SCSI_BUSLOGIC is not set
# CONFIG_SCSI_CPQFCTS is not set
# CONFIG_SCSI_DMX3191D is not set
# CONFIG_SCSI_DTC3280 is not set
# CONFIG_SCSI_EATA is not set
# CONFIG_SCSI_EATA_PIO is not set
# CONFIG_SCSI_FUTURE_DOMAIN is not set
# CONFIG_SCSI_GDTH is not set
# CONFIG_SCSI_GENERIC_NCR5380 is not set
# CONFIG_SCSI_GENERIC_NCR5380_MMIO is not set
# CONFIG_SCSI_IPS is not set
# CONFIG_SCSI_INIA100 is not set
# CONFIG_SCSI_PPA is not set
# CONFIG_SCSI_IMM is not set
# CONFIG_SCSI_NCR53C406A is not set
CONFIG_SCSI_SYM53C8XX_2=m
CONFIG_SCSI_SYM53C8XX_DMA_ADDRESSING_MODE=1
CONFIG_SCSI_SYM53C8XX_DEFAULT_TAGS=16
CONFIG_SCSI_SYM53C8XX_MAX_TAGS=64
# CONFIG_SCSI_SYM53C8XX_IOMAPPED is not set
# CONFIG_SCSI_PAS16 is not set
# CONFIG_SCSI_PSI240I is not set
# CONFIG_SCSI_QLOGIC_FAS is not set
# CONFIG_SCSI_QLOGIC_ISP is not set
# CONFIG_SCSI_QLOGIC_FC is not set
# CONFIG_SCSI_QLOGIC_1280 is not set
CONFIG_SCSI_QLA2XXX=m
# CONFIG_SCSI_QLA21XX is not set
# CONFIG_SCSI_QLA22XX is not set
# CONFIG_SCSI_QLA2300 is not set
# CONFIG_SCSI_QLA2322 is not set
# CONFIG_SCSI_QLA6312 is not set
# CONFIG_SCSI_QLA6322 is not set
# CONFIG_SCSI_SIM710 is not set
# CONFIG_SCSI_SYM53C416 is not set
# CONFIG_SCSI_DC395x is not set
# CONFIG_SCSI_DC390T is not set
# CONFIG_SCSI_T128 is not set
# CONFIG_SCSI_U14_34F is not set
# CONFIG_SCSI_ULTRASTOR is not set
# CONFIG_SCSI_NSP32 is not set
# CONFIG_SCSI_DEBUG is not set

#
# PCMCIA SCSI adapter support
#
# CONFIG_PCMCIA_AHA152X is not set
# CONFIG_PCMCIA_FDOMAIN is not set
# CONFIG_PCMCIA_NINJA_SCSI is not set
# CONFIG_PCMCIA_QLOGIC is not set

#
# Old CD-ROM drivers (not SCSI, not IDE)
#
# CONFIG_CD_NO_IDESCSI is not set

#
# Multi-device support (RAID and LVM)
#
# CONFIG_MD is not set

#
# Fusion MPT device support
#
# CONFIG_FUSION is not set

#
# IEEE 1394 (FireWire) support (EXPERIMENTAL)
#
CONFIG_IEEE1394=m

#
# Subsystem Options
#
# CONFIG_IEEE1394_VERBOSEDEBUG is not set
CONFIG_IEEE1394_OUI_DB=y

#
# Device Drivers
#

#
# Texas Instruments PCILynx requires I2C
#
CONFIG_IEEE1394_OHCI1394=m

#
# Protocol Drivers
#
# CONFIG_IEEE1394_VIDEO1394 is not set
CONFIG_IEEE1394_SBP2=m
# CONFIG_IEEE1394_SBP2_PHYS_DMA is not set
# CONFIG_IEEE1394_ETH1394 is not set
# CONFIG_IEEE1394_DV1394 is not set
CONFIG_IEEE1394_RAWIO=m
# CONFIG_IEEE1394_CMP is not set

#
# I2O device support
#
# CONFIG_I2O is not set

#
# Macintosh device drivers
#

#
# Networking support
#
CONFIG_NET=y

#
# Networking options
#
CONFIG_PACKET=y
CONFIG_PACKET_MMAP=y
# CONFIG_NETLINK_DEV is not set
CONFIG_UNIX=y
CONFIG_NET_KEY=m
CONFIG_INET=y
CONFIG_IP_MULTICAST=y
CONFIG_IP_ADVANCED_ROUTER=y
CONFIG_IP_MULTIPLE_TABLES=y
# CONFIG_IP_ROUTE_FWMARK is not set
CONFIG_IP_ROUTE_NAT=y
CONFIG_IP_ROUTE_MULTIPATH=y
CONFIG_IP_ROUTE_TOS=y
CONFIG_IP_ROUTE_VERBOSE=y
# CONFIG_IP_PNP is not set
CONFIG_NET_IPIP=m
CONFIG_NET_IPGRE=m
CONFIG_NET_IPGRE_BROADCAST=y
CONFIG_IP_MROUTE=y
CONFIG_IP_PIMSM_V1=y
CONFIG_IP_PIMSM_V2=y
# CONFIG_ARPD is not set
# CONFIG_INET_ECN is not set
# CONFIG_SYN_COOKIES is not set
CONFIG_INET_AH=y
CONFIG_INET_ESP=y
CONFIG_INET_IPCOMP=y

#
# IP: Virtual Server Configuration
#
# CONFIG_IP_VS is not set
# CONFIG_IPV6 is not set
# CONFIG_DECNET is not set
# CONFIG_BRIDGE is not set
CONFIG_NETFILTER=y
# CONFIG_NETFILTER_DEBUG is not set

#
# IP: Netfilter Configuration
#
CONFIG_IP_NF_CONNTRACK=m
CONFIG_IP_NF_FTP=m
CONFIG_IP_NF_IRC=m
CONFIG_IP_NF_TFTP=m
CONFIG_IP_NF_AMANDA=m
CONFIG_IP_NF_QUEUE=m
CONFIG_IP_NF_IPTABLES=m
CONFIG_IP_NF_MATCH_LIMIT=m
CONFIG_IP_NF_MATCH_IPRANGE=m
CONFIG_IP_NF_MATCH_MAC=m
CONFIG_IP_NF_MATCH_PKTTYPE=m
CONFIG_IP_NF_MATCH_MARK=m
CONFIG_IP_NF_MATCH_MULTIPORT=m
CONFIG_IP_NF_MATCH_TOS=m
CONFIG_IP_NF_MATCH_RECENT=m
CONFIG_IP_NF_MATCH_ECN=m
CONFIG_IP_NF_MATCH_DSCP=m
CONFIG_IP_NF_MATCH_AH_ESP=m
CONFIG_IP_NF_MATCH_LENGTH=m
CONFIG_IP_NF_MATCH_TTL=m
CONFIG_IP_NF_MATCH_TCPMSS=m
CONFIG_IP_NF_MATCH_HELPER=m
CONFIG_IP_NF_MATCH_STATE=m
CONFIG_IP_NF_MATCH_CONNTRACK=m
CONFIG_IP_NF_MATCH_OWNER=m
CONFIG_IP_NF_FILTER=m
CONFIG_IP_NF_TARGET_REJECT=m
CONFIG_IP_NF_NAT=m
CONFIG_IP_NF_NAT_NEEDED=y
CONFIG_IP_NF_TARGET_MASQUERADE=m
CONFIG_IP_NF_TARGET_REDIRECT=m
CONFIG_IP_NF_TARGET_NETMAP=m
CONFIG_IP_NF_TARGET_SAME=m
CONFIG_IP_NF_NAT_LOCAL=y
CONFIG_IP_NF_NAT_SNMP_BASIC=m
CONFIG_IP_NF_NAT_IRC=m
CONFIG_IP_NF_NAT_FTP=m
CONFIG_IP_NF_NAT_TFTP=m
CONFIG_IP_NF_NAT_AMANDA=m
CONFIG_IP_NF_MANGLE=m
CONFIG_IP_NF_TARGET_TOS=m
CONFIG_IP_NF_TARGET_ECN=m
CONFIG_IP_NF_TARGET_DSCP=m
CONFIG_IP_NF_TARGET_MARK=m
CONFIG_IP_NF_TARGET_CLASSIFY=m
CONFIG_IP_NF_TARGET_LOG=m
CONFIG_IP_NF_TARGET_ULOG=m
CONFIG_IP_NF_TARGET_TCPMSS=m
CONFIG_IP_NF_ARPTABLES=m
CONFIG_IP_NF_ARPFILTER=m
CONFIG_IP_NF_ARP_MANGLE=m
CONFIG_IP_NF_COMPAT_IPCHAINS=m
CONFIG_IP_NF_COMPAT_IPFWADM=m
CONFIG_XFRM=y
# CONFIG_XFRM_USER is not set

#
# SCTP Configuration (EXPERIMENTAL)
#
CONFIG_IPV6_SCTP__=y
# CONFIG_IP_SCTP is not set
# CONFIG_ATM is not set
# CONFIG_VLAN_8021Q is not set
# CONFIG_LLC2 is not set
# CONFIG_IPX is not set
# CONFIG_ATALK is not set
# CONFIG_X25 is not set
# CONFIG_LAPB is not set
# CONFIG_NET_DIVERT is not set
# CONFIG_ECONET is not set
# CONFIG_WAN_ROUTER is not set
# CONFIG_NET_FASTROUTE is not set
# CONFIG_NET_HW_FLOWCONTROL is not set

#
# QoS and/or fair queueing
#
# CONFIG_NET_SCHED is not set

#
# Network testing
#
# CONFIG_NET_PKTGEN is not set
CONFIG_NETDEVICES=y

#
# ARCnet devices
#
# CONFIG_ARCNET is not set
CONFIG_DUMMY=m
# CONFIG_BONDING is not set
# CONFIG_EQUALIZER is not set
# CONFIG_TUN is not set
# CONFIG_NET_SB1000 is not set

#
# Ethernet (10 or 100Mbit)
#
CONFIG_NET_ETHERNET=y
CONFIG_MII=y
# CONFIG_HAPPYMEAL is not set
# CONFIG_SUNGEM is not set
# CONFIG_NET_VENDOR_3COM is not set
# CONFIG_LANCE is not set
# CONFIG_NET_VENDOR_SMC is not set
# CONFIG_NET_VENDOR_RACAL is not set

#
# Tulip family network device support
#
# CONFIG_NET_TULIP is not set
# CONFIG_AT1700 is not set
# CONFIG_DEPCA is not set
# CONFIG_HP100 is not set
# CONFIG_NET_ISA is not set
CONFIG_NET_PCI=y
# CONFIG_PCNET32 is not set
# CONFIG_AMD8111_ETH is not set
# CONFIG_ADAPTEC_STARFIRE is not set
# CONFIG_AC3200 is not set
# CONFIG_APRICOT is not set
# CONFIG_B44 is not set
# CONFIG_FORCEDETH is not set
# CONFIG_CS89x0 is not set
# CONFIG_DGRS is not set
CONFIG_EEPRO100=m
# CONFIG_EEPRO100_PIO is not set
CONFIG_E100=m
# CONFIG_LNE390 is not set
# CONFIG_FEALNX is not set
# CONFIG_NATSEMI is not set
# CONFIG_NE2K_PCI is not set
# CONFIG_NE3210 is not set
# CONFIG_ES3210 is not set
# CONFIG_8139CP is not set
# CONFIG_8139TOO is not set
# CONFIG_SIS900 is not set
# CONFIG_EPIC100 is not set
# CONFIG_SUNDANCE is not set
# CONFIG_TLAN is not set
# CONFIG_VIA_RHINE is not set
# CONFIG_NET_POCKET is not set

#
# Ethernet (1000 Mbit)
#
# CONFIG_ACENIC is not set
# CONFIG_DL2K is not set
# CONFIG_E1000 is not set
# CONFIG_NS83820 is not set
# CONFIG_HAMACHI is not set
# CONFIG_YELLOWFIN is not set
# CONFIG_R8169 is not set
# CONFIG_SIS190 is not set
# CONFIG_SK98LIN is not set
# CONFIG_TIGON3 is not set

#
# Ethernet (10000 Mbit)
#
# CONFIG_IXGB is not set
# CONFIG_FDDI is not set
# CONFIG_HIPPI is not set
# CONFIG_PLIP is not set
CONFIG_PPP=m
CONFIG_PPP_MULTILINK=y
CONFIG_PPP_FILTER=y
CONFIG_PPP_ASYNC=m
CONFIG_PPP_SYNC_TTY=m
CONFIG_PPP_DEFLATE=m
CONFIG_PPP_BSDCOMP=m
CONFIG_PPPOE=m
CONFIG_SLIP=m
CONFIG_SLIP_COMPRESSED=y
CONFIG_SLIP_SMART=y
CONFIG_SLIP_MODE_SLIP6=y

#
# Wireless LAN (non-hamradio)
#
CONFIG_NET_RADIO=y

#
# Obsolete Wireless cards support (pre-802.11)
#
# CONFIG_STRIP is not set
# CONFIG_ARLAN is not set
# CONFIG_WAVELAN is not set
CONFIG_PCMCIA_WAVELAN=m
# CONFIG_PCMCIA_NETWAVE is not set

#
# Wireless 802.11 Frequency Hopping cards support
#
# CONFIG_PCMCIA_RAYCS is not set

#
# Wireless 802.11b ISA/PCI cards support
#
CONFIG_AIRO=m
CONFIG_HERMES=m
CONFIG_PLX_HERMES=m
CONFIG_TMD_HERMES=m
CONFIG_PCI_HERMES=m
# CONFIG_ATMEL is not set

#
# Wireless 802.11b Pcmcia/Cardbus cards support
#
CONFIG_PCMCIA_HERMES=m
CONFIG_AIRO_CS=m
CONFIG_PCMCIA_WL3501=m
CONFIG_NET_WIRELESS=y

#
# Token Ring devices
#
# CONFIG_TR is not set
# CONFIG_NET_FC is not set
# CONFIG_RCPCI is not set
# CONFIG_SHAPER is not set

#
# Wan interfaces
#
# CONFIG_WAN is not set

#
# PCMCIA network device support
#
CONFIG_NET_PCMCIA=y
CONFIG_PCMCIA_3C589=m
CONFIG_PCMCIA_3C574=m
CONFIG_PCMCIA_FMVJ18X=m
CONFIG_PCMCIA_PCNET=m
CONFIG_PCMCIA_NMCLAN=m
CONFIG_PCMCIA_SMC91C92=m
CONFIG_PCMCIA_XIRC2PS=m
CONFIG_PCMCIA_AXNET=m

#
# Amateur Radio support
#
# CONFIG_HAMRADIO is not set

#
# IrDA (infrared) support
#
CONFIG_IRDA=m

#
# IrDA protocols
#
CONFIG_IRLAN=m
CONFIG_IRNET=m
CONFIG_IRCOMM=m
CONFIG_IRDA_ULTRA=y

#
# IrDA options
#
CONFIG_IRDA_CACHE_LAST_LSAP=y
CONFIG_IRDA_FAST_RR=y
CONFIG_IRDA_DEBUG=y

#
# Infrared-port device drivers
#

#
# SIR device drivers
#
CONFIG_IRTTY_SIR=m

#
# Dongle support
#
# CONFIG_DONGLE is not set

#
# Old SIR device drivers
#
CONFIG_IRPORT_SIR=m

#
# Old Serial dongle support
#
# CONFIG_DONGLE_OLD is not set

#
# FIR device drivers
#
CONFIG_USB_IRDA=m
# CONFIG_NSC_FIR is not set
# CONFIG_WINBOND_FIR is not set
CONFIG_TOSHIBA_FIR=m
CONFIG_SMC_IRCC_FIR=m
# CONFIG_ALI_FIR is not set
# CONFIG_VLSI_FIR is not set
# CONFIG_VIA_FIR is not set

#
# Bluetooth support
#
# CONFIG_BT is not set

#
# ISDN subsystem
#
# CONFIG_ISDN_BOOL is not set

#
# Telephony Support
#
# CONFIG_PHONE is not set

#
# Input device support
#
CONFIG_INPUT=y

#
# Userland interfaces
#
CONFIG_INPUT_MOUSEDEV=y
CONFIG_INPUT_MOUSEDEV_PSAUX=y
CONFIG_INPUT_MOUSEDEV_SCREEN_X=1024
CONFIG_INPUT_MOUSEDEV_SCREEN_Y=768
CONFIG_INPUT_JOYDEV=m
CONFIG_INPUT_TSDEV=m
CONFIG_INPUT_TSDEV_SCREEN_X=240
CONFIG_INPUT_TSDEV_SCREEN_Y=320
CONFIG_INPUT_EVDEV=m
CONFIG_INPUT_EVBUG=m

#
# Input I/O drivers
#
# CONFIG_GAMEPORT is not set
CONFIG_SOUND_GAMEPORT=y
CONFIG_SERIO=y
CONFIG_SERIO_I8042=y
CONFIG_SERIO_SERPORT=m
# CONFIG_SERIO_CT82C710 is not set
CONFIG_SERIO_PARKBD=m
CONFIG_SERIO_PCIPS2=m

#
# Input Device Drivers
#
CONFIG_INPUT_KEYBOARD=y
CONFIG_KEYBOARD_ATKBD=y
# CONFIG_KEYBOARD_SUNKBD is not set
# CONFIG_KEYBOARD_XTKBD is not set
# CONFIG_KEYBOARD_NEWTON is not set
CONFIG_INPUT_MOUSE=y
CONFIG_MOUSE_PS2=m
CONFIG_MOUSE_SERIAL=m
CONFIG_MOUSE_INPORT=m
CONFIG_MOUSE_ATIXL=y
CONFIG_MOUSE_LOGIBM=m
# CONFIG_MOUSE_PC110PAD is not set
# CONFIG_INPUT_JOYSTICK is not set
# CONFIG_INPUT_TOUCHSCREEN is not set
CONFIG_INPUT_MISC=y
CONFIG_INPUT_PCSPKR=m
CONFIG_INPUT_UINPUT=m

#
# Character devices
#
CONFIG_VT=y
CONFIG_VT_CONSOLE=y
CONFIG_HW_CONSOLE=y
# CONFIG_SERIAL_NONSTANDARD is not set

#
# Serial drivers
#
CONFIG_SERIAL_8250=m
CONFIG_SERIAL_8250_CS=m
# CONFIG_SERIAL_8250_ACPI is not set
CONFIG_SERIAL_8250_NR_UARTS=4
# CONFIG_SERIAL_8250_EXTENDED is not set

#
# Non-8250 serial port support
#
CONFIG_SERIAL_CORE=m
CONFIG_UNIX98_PTYS=y
CONFIG_UNIX98_PTY_COUNT=2048
CONFIG_PRINTER=m
# CONFIG_LP_CONSOLE is not set
CONFIG_PPDEV=m
CONFIG_TIPAR=m

#
# Mice
#
CONFIG_BUSMOUSE=m
# CONFIG_QIC02_TAPE is not set

#
# IPMI
#
# CONFIG_IPMI_HANDLER is not set

#
# Watchdog Cards
#
# CONFIG_WATCHDOG is not set
CONFIG_HW_RANDOM=m
# CONFIG_NVRAM is not set
CONFIG_RTC=m
CONFIG_GEN_RTC=m
# CONFIG_GEN_RTC_X is not set
# CONFIG_DTLK is not set
# CONFIG_R3964 is not set
# CONFIG_APPLICOM is not set
# CONFIG_SONYPI is not set

#
# Ftape, the floppy tape device driver
#
# CONFIG_FTAPE is not set
CONFIG_AGP=y
# CONFIG_AGP_ALI is not set
# CONFIG_AGP_ATI is not set
# CONFIG_AGP_AMD is not set
# CONFIG_AGP_AMD64 is not set
CONFIG_AGP_INTEL=y
CONFIG_AGP_NVIDIA=m
# CONFIG_AGP_SIS is not set
# CONFIG_AGP_SWORKS is not set
# CONFIG_AGP_VIA is not set
CONFIG_DRM=y
# CONFIG_DRM_TDFX is not set
# CONFIG_DRM_GAMMA is not set
# CONFIG_DRM_R128 is not set
# CONFIG_DRM_RADEON is not set
CONFIG_DRM_I810=m
CONFIG_DRM_I830=m
# CONFIG_DRM_MGA is not set
# CONFIG_DRM_SIS is not set

#
# PCMCIA character devices
#
# CONFIG_SYNCLINK_CS is not set
CONFIG_MWAVE=m
CONFIG_RAW_DRIVER=m
CONFIG_MAX_RAW_DEVS=256
# CONFIG_HANGCHECK_TIMER is not set

#
# I2C support
#
# CONFIG_I2C is not set

#
# Multimedia devices
#
CONFIG_VIDEO_DEV=m

#
# Video For Linux
#

#
# Video Adapters
#
# CONFIG_VIDEO_PMS is not set
CONFIG_VIDEO_BWQCAM=m
CONFIG_VIDEO_CQCAM=m
# CONFIG_VIDEO_CPIA is not set
# CONFIG_VIDEO_STRADIS is not set
# CONFIG_VIDEO_MXB is not set
# CONFIG_VIDEO_DPC is not set
# CONFIG_VIDEO_HEXIUM_ORION is not set
# CONFIG_VIDEO_HEXIUM_GEMINI is not set

#
# Radio Adapters
#
# CONFIG_RADIO_CADET is not set
# CONFIG_RADIO_RTRACK is not set
# CONFIG_RADIO_RTRACK2 is not set
# CONFIG_RADIO_AZTECH is not set
# CONFIG_RADIO_GEMTEK is not set
# CONFIG_RADIO_GEMTEK_PCI is not set
# CONFIG_RADIO_MAXIRADIO is not set
# CONFIG_RADIO_MAESTRO is not set
# CONFIG_RADIO_SF16FMI is not set
# CONFIG_RADIO_TERRATEC is not set
# CONFIG_RADIO_TRUST is not set
# CONFIG_RADIO_TYPHOON is not set
# CONFIG_RADIO_ZOLTRIX is not set

#
# Digital Video Broadcasting Devices
#
# CONFIG_DVB is not set

#
# Graphics support
#
CONFIG_FB=y
# CONFIG_FB_CYBER2000 is not set
# CONFIG_FB_IMSTT is not set
# CONFIG_FB_VGA16 is not set
CONFIG_FB_VESA=y
CONFIG_VIDEO_SELECT=y
# CONFIG_FB_HGA is not set
# CONFIG_FB_RIVA is not set
# CONFIG_FB_I810 is not set
# CONFIG_FB_MATROX is not set
# CONFIG_FB_RADEON_OLD is not set
# CONFIG_FB_RADEON is not set
# CONFIG_FB_ATY128 is not set
# CONFIG_FB_ATY is not set
# CONFIG_FB_SIS is not set
# CONFIG_FB_NEOMAGIC is not set
# CONFIG_FB_KYRO is not set
# CONFIG_FB_3DFX is not set
# CONFIG_FB_VOODOO1 is not set
# CONFIG_FB_TRIDENT is not set
# CONFIG_FB_VIRTUAL is not set

#
# Console display driver support
#
CONFIG_VGA_CONSOLE=y
# CONFIG_MDA_CONSOLE is not set
CONFIG_DUMMY_CONSOLE=y
CONFIG_FRAMEBUFFER_CONSOLE=y
CONFIG_PCI_CONSOLE=y
CONFIG_FONTS=y
CONFIG_FONT_8x8=y
CONFIG_FONT_8x16=y
# CONFIG_FONT_6x11 is not set
# CONFIG_FONT_PEARL_8x8 is not set
# CONFIG_FONT_ACORN_8x8 is not set
# CONFIG_FONT_MINI_4x6 is not set
# CONFIG_FONT_SUN8x16 is not set
# CONFIG_FONT_SUN12x22 is not set

#
# Logo configuration
#
CONFIG_LOGO=y
CONFIG_LOGO_LINUX_MONO=y
CONFIG_LOGO_LINUX_VGA16=y
CONFIG_LOGO_LINUX_CLUT224=y

#
# Sound
#
CONFIG_SOUND=m

#
# Advanced Linux Sound Architecture
#
CONFIG_SND=m
CONFIG_SND_SEQUENCER=m
CONFIG_SND_SEQ_DUMMY=m
CONFIG_SND_OSSEMUL=y
CONFIG_SND_MIXER_OSS=m
CONFIG_SND_PCM_OSS=m
CONFIG_SND_SEQUENCER_OSS=y
CONFIG_SND_RTCTIMER=m
# CONFIG_SND_VERBOSE_PRINTK is not set
# CONFIG_SND_DEBUG is not set

#
# Generic devices
#
# CONFIG_SND_DUMMY is not set
# CONFIG_SND_VIRMIDI is not set
# CONFIG_SND_MTPAV is not set
# CONFIG_SND_SERIAL_U16550 is not set
# CONFIG_SND_MPU401 is not set

#
# ISA devices
#
# CONFIG_SND_AD1816A is not set
# CONFIG_SND_AD1848 is not set
# CONFIG_SND_CS4231 is not set
# CONFIG_SND_CS4232 is not set
# CONFIG_SND_CS4236 is not set
# CONFIG_SND_ES968 is not set
# CONFIG_SND_ES1688 is not set
# CONFIG_SND_ES18XX is not set
# CONFIG_SND_GUSCLASSIC is not set
# CONFIG_SND_GUSEXTREME is not set
# CONFIG_SND_GUSMAX is not set
# CONFIG_SND_INTERWAVE is not set
# CONFIG_SND_INTERWAVE_STB is not set
# CONFIG_SND_OPTI92X_AD1848 is not set
# CONFIG_SND_OPTI92X_CS4231 is not set
# CONFIG_SND_OPTI93X is not set
# CONFIG_SND_SB8 is not set
# CONFIG_SND_SB16 is not set
# CONFIG_SND_SBAWE is not set
# CONFIG_SND_WAVEFRONT is not set
# CONFIG_SND_ALS100 is not set
# CONFIG_SND_AZT2320 is not set
# CONFIG_SND_CMI8330 is not set
# CONFIG_SND_DT019X is not set
# CONFIG_SND_OPL3SA2 is not set
# CONFIG_SND_SGALAXY is not set
# CONFIG_SND_SSCAPE is not set

#
# PCI devices
#
# CONFIG_SND_ALI5451 is not set
# CONFIG_SND_AZT3328 is not set
# CONFIG_SND_BT87X is not set
# CONFIG_SND_CS46XX is not set
# CONFIG_SND_CS4281 is not set
# CONFIG_SND_EMU10K1 is not set
# CONFIG_SND_KORG1212 is not set
# CONFIG_SND_NM256 is not set
# CONFIG_SND_RME32 is not set
# CONFIG_SND_RME96 is not set
# CONFIG_SND_RME9652 is not set
# CONFIG_SND_HDSP is not set
# CONFIG_SND_TRIDENT is not set
# CONFIG_SND_YMFPCI is not set
# CONFIG_SND_ALS4000 is not set
# CONFIG_SND_CMIPCI is not set
# CONFIG_SND_ENS1370 is not set
# CONFIG_SND_ENS1371 is not set
# CONFIG_SND_ES1938 is not set
# CONFIG_SND_ES1968 is not set
# CONFIG_SND_MAESTRO3 is not set
# CONFIG_SND_FM801 is not set
# CONFIG_SND_ICE1712 is not set
# CONFIG_SND_ICE1724 is not set
CONFIG_SND_INTEL8X0=m
# CONFIG_SND_SONICVIBES is not set
# CONFIG_SND_VIA82XX is not set
# CONFIG_SND_VX222 is not set

#
# ALSA USB devices
#
# CONFIG_SND_USB_AUDIO is not set

#
# PCMCIA devices
#
# CONFIG_SND_VXPOCKET is not set
# CONFIG_SND_VXP440 is not set

#
# Open Sound System
#
# CONFIG_SOUND_PRIME is not set

#
# USB support
#
CONFIG_USB=y
# CONFIG_USB_DEBUG is not set

#
# Miscellaneous USB options
#
CONFIG_USB_DEVICEFS=y
# CONFIG_USB_BANDWIDTH is not set
# CONFIG_USB_DYNAMIC_MINORS is not set

#
# USB Host Controller Drivers
#
CONFIG_USB_EHCI_HCD=m
CONFIG_USB_OHCI_HCD=m
CONFIG_USB_UHCI_HCD=y

#
# USB Device Class drivers
#
# CONFIG_USB_AUDIO is not set
# CONFIG_USB_BLUETOOTH_TTY is not set
# CONFIG_USB_MIDI is not set
# CONFIG_USB_ACM is not set
CONFIG_USB_PRINTER=m
CONFIG_USB_STORAGE=m
# CONFIG_USB_STORAGE_DEBUG is not set
# CONFIG_USB_STORAGE_DATAFAB is not set
# CONFIG_USB_STORAGE_FREECOM is not set
# CONFIG_USB_STORAGE_ISD200 is not set
# CONFIG_USB_STORAGE_DPCM is not set
# CONFIG_USB_STORAGE_HP8200e is not set
CONFIG_USB_STORAGE_SDDR09=y
CONFIG_USB_STORAGE_SDDR55=y
CONFIG_USB_STORAGE_JUMPSHOT=y

#
# USB Human Interface Devices (HID)
#
CONFIG_USB_HID=m
CONFIG_USB_HIDINPUT=y
# CONFIG_HID_FF is not set
CONFIG_USB_HIDDEV=y

#
# USB HID Boot Protocol drivers
#
# CONFIG_USB_KBD is not set
# CONFIG_USB_MOUSE is not set
# CONFIG_USB_AIPTEK is not set
# CONFIG_USB_WACOM is not set
# CONFIG_USB_KBTAB is not set
# CONFIG_USB_POWERMATE is not set
# CONFIG_USB_XPAD is not set

#
# USB Imaging devices
#
# CONFIG_USB_MDC800 is not set
# CONFIG_USB_MICROTEK is not set
# CONFIG_USB_HPUSBSCSI is not set

#
# USB Multimedia devices
#
# CONFIG_USB_DABUSB is not set
CONFIG_USB_VICAM=m
# CONFIG_USB_DSBR is not set
CONFIG_USB_IBMCAM=m
CONFIG_USB_KONICAWC=m
CONFIG_USB_OV511=m
CONFIG_USB_PWC=m
CONFIG_USB_SE401=m
CONFIG_USB_STV680=m

#
# USB Network adaptors
#
# CONFIG_USB_CATC is not set
# CONFIG_USB_KAWETH is not set
# CONFIG_USB_PEGASUS is not set
# CONFIG_USB_RTL8150 is not set
CONFIG_USB_USBNET=m

#
# USB Host-to-Host Cables
#
# CONFIG_USB_AN2720 is not set
# CONFIG_USB_BELKIN is not set
# CONFIG_USB_GENESYS is not set
# CONFIG_USB_NET1080 is not set
# CONFIG_USB_PL2301 is not set

#
# Intelligent USB Devices/Gadgets
#
CONFIG_USB_ARMLINUX=y
# CONFIG_USB_EPSON2888 is not set
CONFIG_USB_ZAURUS=y
CONFIG_USB_CDCETHER=y

#
# USB Network Adapters
#
# CONFIG_USB_AX8817X is not set

#
# USB port drivers
#
# CONFIG_USB_USS720 is not set

#
# USB Serial Converter support
#
CONFIG_USB_SERIAL=m
CONFIG_USB_SERIAL_GENERIC=y
CONFIG_USB_SERIAL_BELKIN=m
# CONFIG_USB_SERIAL_WHITEHEAT is not set
CONFIG_USB_SERIAL_DIGI_ACCELEPORT=m
# CONFIG_USB_SERIAL_EMPEG is not set
# CONFIG_USB_SERIAL_FTDI_SIO is not set
CONFIG_USB_SERIAL_VISOR=m
CONFIG_USB_SERIAL_IPAQ=m
CONFIG_USB_SERIAL_IR=m
# CONFIG_USB_SERIAL_EDGEPORT is not set
# CONFIG_USB_SERIAL_EDGEPORT_TI is not set
CONFIG_USB_SERIAL_KEYSPAN_PDA=m
CONFIG_USB_SERIAL_KEYSPAN=m
CONFIG_USB_SERIAL_KEYSPAN_MPR=y
CONFIG_USB_SERIAL_KEYSPAN_USA28=y
CONFIG_USB_SERIAL_KEYSPAN_USA28X=y
CONFIG_USB_SERIAL_KEYSPAN_USA28XA=y
CONFIG_USB_SERIAL_KEYSPAN_USA28XB=y
CONFIG_USB_SERIAL_KEYSPAN_USA19=y
CONFIG_USB_SERIAL_KEYSPAN_USA18X=y
CONFIG_USB_SERIAL_KEYSPAN_USA19W=y
CONFIG_USB_SERIAL_KEYSPAN_USA19QW=y
CONFIG_USB_SERIAL_KEYSPAN_USA19QI=y
CONFIG_USB_SERIAL_KEYSPAN_USA49W=y
CONFIG_USB_SERIAL_KEYSPAN_USA49WLC=y
CONFIG_USB_SERIAL_KLSI=m
# CONFIG_USB_SERIAL_KOBIL_SCT is not set
# CONFIG_USB_SERIAL_MCT_U232 is not set
# CONFIG_USB_SERIAL_PL2303 is not set
# CONFIG_USB_SERIAL_SAFE is not set
# CONFIG_USB_SERIAL_CYBERJACK is not set
# CONFIG_USB_SERIAL_XIRCOM is not set
# CONFIG_USB_SERIAL_OMNINET is not set
CONFIG_USB_EZUSB=y

#
# USB Miscellaneous drivers
#
# CONFIG_USB_EMI62 is not set
# CONFIG_USB_EMI26 is not set
CONFIG_USB_TIGL=m
# CONFIG_USB_AUERSWALD is not set
# CONFIG_USB_RIO500 is not set
# CONFIG_USB_LEGOTOWER is not set
# CONFIG_USB_BRLVGER is not set
CONFIG_USB_LCD=m
CONFIG_USB_LED=m
# CONFIG_USB_TEST is not set

#
# USB Gadget Support
#
CONFIG_USB_GADGET=m
CONFIG_USB_GADGET_NET2280=y
CONFIG_USB_NET2280=m
# CONFIG_USB_GADGET_PXA2XX is not set
# CONFIG_USB_GADGET_GOKU is not set
# CONFIG_USB_GADGET_SA1100 is not set
# CONFIG_USB_ZERO is not set
# CONFIG_USB_ETH is not set
# CONFIG_USB_GADGETFS is not set
# CONFIG_USB_FILE_STORAGE is not set
# CONFIG_USB_G_SERIAL is not set

#
# File systems
#
CONFIG_EXT2_FS=y
CONFIG_EXT2_FS_XATTR=y
CONFIG_EXT2_FS_POSIX_ACL=y
CONFIG_EXT2_FS_SECURITY=y
CONFIG_EXT3_FS=y
CONFIG_EXT3_FS_XATTR=y
CONFIG_EXT3_FS_POSIX_ACL=y
CONFIG_EXT3_FS_SECURITY=y
CONFIG_JBD=y
# CONFIG_JBD_DEBUG is not set
CONFIG_FS_MBCACHE=y
# CONFIG_REISERFS_FS is not set
# CONFIG_JFS_FS is not set
CONFIG_FS_POSIX_ACL=y
# CONFIG_XFS_FS is not set
# CONFIG_MINIX_FS is not set
# CONFIG_ROMFS_FS is not set
# CONFIG_QUOTA is not set
CONFIG_AUTOFS_FS=m
CONFIG_AUTOFS4_FS=m

#
# CD-ROM/DVD Filesystems
#
CONFIG_ISO9660_FS=y
CONFIG_JOLIET=y
CONFIG_ZISOFS=y
CONFIG_ZISOFS_FS=y
CONFIG_UDF_FS=y

#
# DOS/FAT/NT Filesystems
#
CONFIG_FAT_FS=y
CONFIG_MSDOS_FS=y
CONFIG_VFAT_FS=y
CONFIG_NTFS_FS=y
CONFIG_NTFS_DEBUG=y
CONFIG_NTFS_RW=y

#
# Pseudo filesystems
#
CONFIG_PROC_FS=y
CONFIG_PROC_KCORE=y
# CONFIG_DEVFS_FS is not set
CONFIG_DEVPTS_FS=y
# CONFIG_DEVPTS_FS_XATTR is not set
CONFIG_TMPFS=y
# CONFIG_HUGETLBFS is not set
# CONFIG_HUGETLB_PAGE is not set
CONFIG_RAMFS=y

#
# Miscellaneous filesystems
#
# CONFIG_ADFS_FS is not set
# CONFIG_AFFS_FS is not set
# CONFIG_HFS_FS is not set
# CONFIG_BEFS_FS is not set
# CONFIG_BFS_FS is not set
# CONFIG_EFS_FS is not set
# CONFIG_CRAMFS is not set
# CONFIG_VXFS_FS is not set
# CONFIG_HPFS_FS is not set
# CONFIG_QNX4FS_FS is not set
CONFIG_SYSV_FS=m
CONFIG_UFS_FS=m
CONFIG_UFS_FS_WRITE=y

#
# Network File Systems
#
CONFIG_NFS_FS=y
CONFIG_NFS_V3=y
CONFIG_NFS_V4=y
CONFIG_NFS_DIRECTIO=y
CONFIG_NFSD=y
CONFIG_NFSD_V3=y
CONFIG_NFSD_V4=y
CONFIG_NFSD_TCP=y
CONFIG_LOCKD=y
CONFIG_LOCKD_V4=y
CONFIG_EXPORTFS=y
CONFIG_SUNRPC=y
# CONFIG_SUNRPC_GSS is not set
CONFIG_SMB_FS=y
CONFIG_SMB_NLS_DEFAULT=y
CONFIG_SMB_NLS_REMOTE="cp437"
CONFIG_CIFS=y
# CONFIG_NCP_FS is not set
# CONFIG_CODA_FS is not set
# CONFIG_INTERMEZZO_FS is not set
# CONFIG_AFS_FS is not set

#
# Partition Types
#
CONFIG_PARTITION_ADVANCED=y
# CONFIG_ACORN_PARTITION is not set
# CONFIG_OSF_PARTITION is not set
# CONFIG_AMIGA_PARTITION is not set
# CONFIG_ATARI_PARTITION is not set
# CONFIG_MAC_PARTITION is not set
CONFIG_MSDOS_PARTITION=y
CONFIG_BSD_DISKLABEL=y
# CONFIG_MINIX_SUBPARTITION is not set
CONFIG_SOLARIS_X86_PARTITION=y
# CONFIG_UNIXWARE_DISKLABEL is not set
CONFIG_LDM_PARTITION=y
# CONFIG_LDM_DEBUG is not set
# CONFIG_NEC98_PARTITION is not set
# CONFIG_SGI_PARTITION is not set
# CONFIG_ULTRIX_PARTITION is not set
CONFIG_SUN_PARTITION=y
# CONFIG_EFI_PARTITION is not set

#
# Native Language Support
#
CONFIG_NLS=y
CONFIG_NLS_DEFAULT="iso8859-1"
CONFIG_NLS_CODEPAGE_437=y
CONFIG_NLS_CODEPAGE_737=m
CONFIG_NLS_CODEPAGE_775=m
CONFIG_NLS_CODEPAGE_850=m
CONFIG_NLS_CODEPAGE_852=m
CONFIG_NLS_CODEPAGE_855=m
CONFIG_NLS_CODEPAGE_857=m
CONFIG_NLS_CODEPAGE_860=m
CONFIG_NLS_CODEPAGE_861=m
CONFIG_NLS_CODEPAGE_862=m
CONFIG_NLS_CODEPAGE_863=m
CONFIG_NLS_CODEPAGE_864=m
CONFIG_NLS_CODEPAGE_865=m
CONFIG_NLS_CODEPAGE_866=m
CONFIG_NLS_CODEPAGE_869=m
CONFIG_NLS_CODEPAGE_936=m
CONFIG_NLS_CODEPAGE_950=m
CONFIG_NLS_CODEPAGE_932=m
CONFIG_NLS_CODEPAGE_949=m
CONFIG_NLS_CODEPAGE_874=m
CONFIG_NLS_ISO8859_8=m
CONFIG_NLS_CODEPAGE_1250=m
CONFIG_NLS_CODEPAGE_1251=m
CONFIG_NLS_ISO8859_1=y
CONFIG_NLS_ISO8859_2=m
CONFIG_NLS_ISO8859_3=m
CONFIG_NLS_ISO8859_4=m
CONFIG_NLS_ISO8859_5=m
CONFIG_NLS_ISO8859_6=m
CONFIG_NLS_ISO8859_7=m
CONFIG_NLS_ISO8859_9=m
CONFIG_NLS_ISO8859_13=m
CONFIG_NLS_ISO8859_14=m
CONFIG_NLS_ISO8859_15=m
CONFIG_NLS_KOI8_R=m
CONFIG_NLS_KOI8_U=m
CONFIG_NLS_UTF8=m

#
# Profiling support
#
CONFIG_PROFILING=y
CONFIG_OPROFILE=y

#
# Kernel hacking
#
# CONFIG_DEBUG_KERNEL is not set
CONFIG_DEBUG_SPINLOCK_SLEEP=y
# CONFIG_FRAME_POINTER is not set
CONFIG_X86_FIND_SMP_CONFIG=y
CONFIG_X86_MPPARSE=y

#
# Security options
#
# CONFIG_SECURITY is not set

#
# Cryptographic options
#
CONFIG_CRYPTO=y
CONFIG_CRYPTO_HMAC=y
CONFIG_CRYPTO_NULL=m
CONFIG_CRYPTO_MD4=m
CONFIG_CRYPTO_MD5=y
CONFIG_CRYPTO_SHA1=y
CONFIG_CRYPTO_SHA256=m
CONFIG_CRYPTO_SHA512=m
CONFIG_CRYPTO_DES=y
CONFIG_CRYPTO_BLOWFISH=m
CONFIG_CRYPTO_TWOFISH=m
CONFIG_CRYPTO_SERPENT=m
CONFIG_CRYPTO_AES=m
CONFIG_CRYPTO_CAST5=m
CONFIG_CRYPTO_CAST6=m
CONFIG_CRYPTO_DEFLATE=y
CONFIG_CRYPTO_TEST=m

#
# Library routines
#
CONFIG_CRC32=y
CONFIG_ZLIB_INFLATE=y
CONFIG_ZLIB_DEFLATE=y
CONFIG_X86_BIOS_REBOOT=y
CONFIG_PC=y

--0-1364067076-1077069240=:46165
Content-Type: text/plain; name="dmesg.txt"
Content-Disposition: inline; filename="dmesg.txt"
Content-Description: dmesg.txt

Linux version 2.6.3-rc3 (root@noone) (gcc version 3.3.2 20031022 (Red Hat Linux 3.3.2-1)) #1 Mon Feb 16 23:43:00 CST 2004
BIOS-provided physical RAM map:
 BIOS-e820: 0000000000000000 - 000000000009fc00 (usable)
 BIOS-e820: 000000000009fc00 - 00000000000a0000 (reserved)
 BIOS-e820: 00000000000e0000 - 00000000000eee00 (reserved)
 BIOS-e820: 00000000000eee00 - 00000000000ef000 (ACPI NVS)
 BIOS-e820: 00000000000ef000 - 0000000000100000 (reserved)
 BIOS-e820: 0000000000100000 - 000000002ffd0000 (usable)
 BIOS-e820: 000000002ffd0000 - 000000002ffe0000 (ACPI data)
 BIOS-e820: 000000002ffe0000 - 0000000030000000 (reserved)
 BIOS-e820: 00000000feda0000 - 00000000fedc0000 (reserved)
 BIOS-e820: 00000000ffb80000 - 00000000ffc00000 (reserved)
 BIOS-e820: 00000000fff80000 - 0000000100000000 (reserved)
767MB LOWMEM available.
On node 0 totalpages: 196560
  DMA zone: 4096 pages, LIFO batch:1
  Normal zone: 192464 pages, LIFO batch:16
  HighMem zone: 0 pages, LIFO batch:1
DMI 2.3 present.
Built 1 zonelists
Kernel command line: ro root=/dev/hda5 hdc=ide-scsi rhgb pci=usepirqmask
ide_setup: hdc=ide-scsi
No local APIC present or hardware disabled
Initializing CPU#0
PID hash table entries: 4096 (order 12: 32768 bytes)
Detected 1794.464 MHz processor.
Using tsc for high-res timesource
Console: colour VGA+ 80x25
Memory: 774176k/786240k available (2224k kernel code, 11316k reserved, 887k data, 140k init, 0k highmem)
Checking if this processor honours the WP bit even in supervisor mode... Ok.
Calibrating delay loop... 3547.13 BogoMIPS
Dentry cache hash table entries: 131072 (order: 7, 524288 bytes)
Inode-cache hash table entries: 65536 (order: 6, 262144 bytes)
Mount-cache hash table entries: 512 (order: 0, 4096 bytes)
CPU:     After generic identify, caps: 3febf9ff 00000000 00000000 00000000
CPU:     After vendor identify, caps: 3febf9ff 00000000 00000000 00000000
CPU: Trace cache: 12K uops, L1 D cache: 8K
CPU: L2 cache: 512K
CPU:     After all inits, caps: 3febf9ff 00000000 00000000 00000080
Intel machine check architecture supported.
Intel machine check reporting enabled on CPU#0.
CPU#0: Intel P4/Xeon Extended MCE MSRs (12) available
CPU#0: Thermal monitoring enabled
CPU: Intel(R) Pentium(R) 4 Mobile CPU 1.80GHz stepping 04
Enabling fast FPU save and restore... done.
Enabling unmasked SIMD FPU exception support... done.
Checking 'hlt' instruction... OK.
POSIX conformance testing by UNIFIX
NET: Registered protocol family 16
EISA bus registered
PCI: PCI BIOS revision 2.10 entry at 0xfcd8a, last bus=5
PCI: Using configuration type 1
mtrr: v2.0 (20020519)
Linux Plug and Play Support v0.97 (c) Adam Belay
Toshiba System Managment Mode driver v1.11 26/9/2001
drivers/usb/core/usb.c: registered new driver usbfs
drivers/usb/core/usb.c: registered new driver hub
PCI: Probing PCI hardware
PCI: Probing PCI hardware (bus 00)
Transparent bridge - 0000:00:1e.0
PCI: Using IRQ router PIIX/ICH [8086/248c] at 0000:00:1f.0
PCI: <NULL> IRQ 6 for device 0000:00:1d.2
PCI: Sharing IRQ 6 with 0000:00:1f.1
PCI: Found IRQ 11 for device 0000:02:0b.0
PCI: Sharing IRQ 11 with 0000:00:1d.0
PCI: Sharing IRQ 11 with 0000:02:0d.0
SBF: Simple Boot Flag extension found and enabled.
SBF: Setting boot flags 0x1
Machine check exception polling timer started.
Installing knfsd (copyright (C) 1996 okir@monad.swb.de).
NTFS driver 2.1.6 [Flags: R/W DEBUG].
udf: registering filesystem
Initializing Cryptographic API
isapnp: Scanning for PnP cards...
isapnp: No Plug & Play device found
pty: 2048 Unix98 ptys configured
Linux agpgart interface v0.100 (c) Dave Jones
agpgart: Detected an Intel i845 Chipset.
agpgart: Maximum main memory to use for agp memory: 690M
agpgart: AGP aperture is 256M @ 0xe0000000
loop: loaded (max 8 devices)
Using anticipatory io scheduler
nbd: registered device at major 43
Uniform Multi-Platform E-IDE driver Revision: 7.00alpha2
ide: Assuming 33MHz system bus speed for PIO modes; override with idebus=xx
ICH3M: IDE controller at PCI slot 0000:00:1f.1
PCI: Assigned IRQ 11 for device 0000:00:1f.1
PCI: Sharing IRQ 11 with 0000:00:1d.2
ICH3M: chipset revision 2
ICH3M: not 100% native mode: will probe irqs later
    ide0: BM-DMA at 0xcfa0-0xcfa7, BIOS settings: hda:DMA, hdb:pio
    ide1: BM-DMA at 0xcfa8-0xcfaf, BIOS settings: hdc:DMA, hdd:pio
hda: TOSHIBA MK6021GAS, ATA DISK drive
ide0 at 0x1f0-0x1f7,0x3f6 on irq 14
hdc: UJDA730 DVD/CDRW, ATAPI CD/DVD-ROM drive
ide1 at 0x170-0x177,0x376 on irq 15
hda: max request size: 128KiB
hda: 117210240 sectors (60011 MB), CHS=65535/16/63, UDMA(100)
 hda: hda1 hda2 hda3 hda4 < hda5 hda6 hda7 >
drivers/usb/host/uhci-hcd.c: USB Universal Host Controller Interface driver v2.1
PCI: Found IRQ 11 for device 0000:00:1d.0
PCI: Sharing IRQ 11 with 0000:02:0b.0
PCI: Sharing IRQ 11 with 0000:02:0d.0
uhci_hcd 0000:00:1d.0: UHCI Host Controller
PCI: Setting latency timer of device 0000:00:1d.0 to 64
uhci_hcd 0000:00:1d.0: irq 11, io base 0000efe0
uhci_hcd 0000:00:1d.0: new USB bus registered, assigned bus number 1
hub 1-0:1.0: USB hub found
hub 1-0:1.0: 2 ports detected
PCI: Assigned IRQ 11 for device 0000:00:1d.1
uhci_hcd 0000:00:1d.1: UHCI Host Controller
PCI: Setting latency timer of device 0000:00:1d.1 to 64
uhci_hcd 0000:00:1d.1: irq 11, io base 0000ef80
uhci_hcd 0000:00:1d.1: new USB bus registered, assigned bus number 2
hub 2-0:1.0: USB hub found
hub 2-0:1.0: 2 ports detected
PCI: Enabling device 0000:00:1d.2 (0000 -> 0001)
PCI: Found IRQ 11 for device 0000:00:1d.2
PCI: Sharing IRQ 11 with 0000:00:1f.1
uhci_hcd 0000:00:1d.2: UHCI Host Controller
PCI: Setting latency timer of device 0000:00:1d.2 to 64
uhci_hcd 0000:00:1d.2: irq 11, io base 00001000
uhci_hcd 0000:00:1d.2: new USB bus registered, assigned bus number 3
hub 3-0:1.0: USB hub found
hub 3-0:1.0: 2 ports detected
mice: PS/2 mouse device common for all mice
serio: i8042 AUX port at 0x60,0x64 irq 12
serio: i8042 KBD port at 0x60,0x64 irq 1
input: AT Translated Set 2 keyboard on isa0060/serio0
NET: Registered protocol family 2
IP: routing cache hash table of 8192 buckets, 64Kbytes
TCP: Hash tables configured (established 262144 bind 65536)
NET: Registered protocol family 1
NET: Registered protocol family 17
EXT3-fs: INFO: recovery required on readonly filesystem.
EXT3-fs: write access will be enabled during recovery.
usb 1-2: new full speed USB device using address 2
usb 2-2: new full speed USB device using address 2
kjournald starting.  Commit interval 5 seconds
EXT3-fs: hda5: orphan cleanup on readonly fs
ext3_orphan_cleanup: deleting unreferenced inode 2114502
ext3_orphan_cleanup: deleting unreferenced inode 2114501
ext3_orphan_cleanup: deleting unreferenced inode 2113637
EXT3-fs: hda5: 3 orphan inodes deleted
EXT3-fs: recovery complete.
EXT3-fs: mounted filesystem with ordered data mode.
VFS: Mounted root (ext3 filesystem) readonly.
Freeing unused kernel memory: 140k freed
Real Time Clock Driver v1.12
drivers/usb/core/usb.c: registered new driver hiddev
input: USB HID v1.00 Mouse [Synaptics Inc. Synaptics cPad] on usb-0000:00:1d.1-2
drivers/usb/core/usb.c: registered new driver hid
drivers/usb/input/hid-core.c: v2.0:USB HID core driver
EXT3 FS on hda5, internal journal
Adding 1028152k swap on /dev/hda3.  Priority:-1 extents:1
kjournald starting.  Commit interval 5 seconds
EXT3 FS on hda2, internal journal
EXT3-fs: mounted filesystem with ordered data mode.
kjournald starting.  Commit interval 5 seconds
EXT3 FS on hda6, internal journal
EXT3-fs: mounted filesystem with ordered data mode.
NTFS volume version 3.1.
SCSI subsystem initialized
ide-scsi is deprecated for cd burning! Use ide-cd and give dev=/dev/hdX as device
scsi0 : SCSI host adapter emulation for IDE ATAPI devices
  Vendor: MATSHITA  Model: UJDA730 DVD/CDRW  Rev: 1.00
  Type:   CD-ROM                             ANSI SCSI revision: 02
sr0: scsi3-mmc drive: 24x/24x writer cd/rw xa/form2 cdda tray
Uniform CD-ROM driver Revision: 3.20
Attached scsi CD-ROM sr0 at scsi0, channel 0, id 0, lun 0
IA-32 Microcode Update Driver: v1.13 <tigran@veritas.com>
microcode: error! Bad data in microcode data file
microcode: Error in the microcode data
ip_tables: (C) 2000-2002 Netfilter core team
Intel(R) PRO/100 Network Driver - version 2.3.36-k1
Copyright (c) 2003 Intel Corporation

PCI: Assigned IRQ 11 for device 0000:02:08.0
e100: selftest OK.
e100: eth0: Intel(R) PRO/100 Network Connection
  Hardware receive checksums enabled

ip_tables: (C) 2000-2002 Netfilter core team
e100: eth0 NIC Link is Up 100 Mbps Full duplex
Linux Kernel Card Services
  options:  [pci] [cardbus] [pm]
PCI: Enabling device 0000:02:0a.0 (0000 -> 0002)
PCI: Assigned IRQ 11 for device 0000:02:0a.0
Yenta: CardBus bridge found at 0000:02:0a.0 [12a3:ab01]
Yenta: Using CSCINT to route CSC interrupts to PCI
Yenta: Routing CardBus interrupts to PCI
spurious 8259A interrupt: IRQ7.
Yenta: ISA IRQ mask 0x0000, PCI irq 11
Socket status: 30000010
PCI: Enabling device 0000:02:0b.0 (0000 -> 0002)
PCI: Found IRQ 11 for device 0000:02:0b.0
PCI: Sharing IRQ 11 with 0000:00:1d.0
PCI: Sharing IRQ 11 with 0000:02:0d.0
Yenta: CardBus bridge found at 0000:02:0b.0 [1179:0001]
Yenta: ISA IRQ mask 0x0408, PCI irq 11
Socket status: 30000007
PCI: Enabling device 0000:02:0b.1 (0000 -> 0002)
PCI: Assigned IRQ 11 for device 0000:02:0b.1
PCI: Sharing IRQ 11 with 0000:00:1f.5
PCI: Sharing IRQ 11 with 0000:00:1f.6
PCI: Sharing IRQ 11 with 0000:02:0c.0
Yenta: CardBus bridge found at 0000:02:0b.1 [1179:0001]
Yenta: ISA IRQ mask 0x0408, PCI irq 11
Socket status: 30000007
cs: IO port probe 0x0c00-0x0cff: clean.
cs: IO port probe 0x0100-0x04ff: excluding 0x1e0-0x1e7 0x3c0-0x3df 0x4d0-0x4d7
cs: IO port probe 0x0a00-0x0aff: clean.
cs: memory probe 0xa0000000-0xa0ffffff: clean.
UDF-fs DEBUG fs/udf/lowlevel.c:57:udf_get_last_session: XA disk: no, vol_desc_start=0
UDF-fs DEBUG fs/udf/super.c:1544:udf_fill_super: Multi-session=0
UDF-fs DEBUG fs/udf/super.c:532:udf_vrs: Starting at sector 16 (2048 byte sectors)
orinoco.c 0.13e (David Gibson <hermes@gibson.dropbear.id.au> and others)
orinoco_cs.c 0.13e (David Gibson <hermes@gibson.dropbear.id.au> and others)
eth1: Station identity 001f:0001:0008:000a
eth1: Looks like a Lucent/Agere firmware version 8.10
eth1: Ad-hoc demo mode supported
eth1: IEEE standard IBSS ad-hoc mode supported
eth1: WEP supported, 104-bit key
eth1: MAC address 00:02:2D:6B:20:E9
eth1: Station name "HERMES I"
eth1: ready
eth1: index 0x01: Vcc 3.3, irq 11, io 0x0100-0x013f
UDF-fs DEBUG fs/udf/super.c:559:udf_vrs: ISO9660 Primary Volume Descriptor found
UDF-fs DEBUG fs/udf/super.c:562:udf_vrs: ISO9660 Supplementary Volume Descriptor found
UDF-fs DEBUG fs/udf/super.c:568:udf_vrs: ISO9660 Volume Descriptor Set Terminator found
UDF-fs: No VRS found
ISO 9660 Extensions: Microsoft Joliet Level 3
ISO 9660 Extensions: RRIP_1991A
irda_init()
NET: Registered protocol family 23
lp: driver loaded but no devices found
ohci1394: $Rev: 1131 $ Ben Collins <bcollins@debian.org>
PCI: Enabling device 0000:02:07.0 (0000 -> 0002)
PCI: Assigned IRQ 11 for device 0000:02:07.0
PCI: Setting latency timer of device 0000:02:07.0 to 64
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Runaway loop while stopping context: ...
ohci1394: fw-host0: Runaway loop while stopping context: ...
ohci1394: fw-host0: Runaway loop while stopping context: ...
ohci1394: fw-host0: Runaway loop while stopping context: ...
ohci1394: fw-host0: OHCI-1394 165.165 (PCI): IRQ=[11]  MMIO=[30000800-30000fff]  Max Packet=[65536]
ieee1394: Node manager called hpsb_create_hostinfo when hostinfo already exists
ieee1394: NodeMgr: out of memory in add host
sbp2: $Rev: 1130 $ Ben Collins <bcollins@debian.org>
raw1394: /dev/raw1394 device initialized
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
atkbd.c: Unknown key released (translated set 2, code 0x7a on isa0060/serio0).
atkbd.c: This is an XFree86 bug. It shouldn't access hardware directly.
atkbd.c: Unknown key released (translated set 2, code 0x7a on isa0060/serio0).
atkbd.c: This is an XFree86 bug. It shouldn't access hardware directly.
PCI: Enabling device 0000:00:1f.5 (0000 -> 0001)
PCI: Found IRQ 11 for device 0000:00:1f.5
PCI: Sharing IRQ 11 with 0000:00:1f.6
PCI: Sharing IRQ 11 with 0000:02:0b.1
PCI: Sharing IRQ 11 with 0000:02:0c.0
PCI: Setting latency timer of device 0000:00:1f.5 to 64
MC'97 1 converters and GPIO not ready (0xf200)
intel8x0_measure_ac97_clock: measured 49503 usecs
intel8x0: clocking to 48000
::::::::::::::
dmesg-263rc4-sbp2_1096.txt
::::::::::::::
Linux version 2.6.3-rc4 (root@noone.notme.org) (gcc version 3.3.2 20031022 (Red Hat Linux 3.3.2-1)) #1 Tue Feb 17 13:52:22 CST 2004
BIOS-provided physical RAM map:
 BIOS-e820: 0000000000000000 - 000000000009fc00 (usable)
 BIOS-e820: 000000000009fc00 - 00000000000a0000 (reserved)
 BIOS-e820: 00000000000e0000 - 00000000000eee00 (reserved)
 BIOS-e820: 00000000000eee00 - 00000000000ef000 (ACPI NVS)
 BIOS-e820: 00000000000ef000 - 0000000000100000 (reserved)
 BIOS-e820: 0000000000100000 - 000000002ffd0000 (usable)
 BIOS-e820: 000000002ffd0000 - 000000002ffe0000 (ACPI data)
 BIOS-e820: 000000002ffe0000 - 0000000030000000 (reserved)
 BIOS-e820: 00000000feda0000 - 00000000fedc0000 (reserved)
 BIOS-e820: 00000000ffb80000 - 00000000ffc00000 (reserved)
 BIOS-e820: 00000000fff80000 - 0000000100000000 (reserved)
767MB LOWMEM available.
On node 0 totalpages: 196560
  DMA zone: 4096 pages, LIFO batch:1
  Normal zone: 192464 pages, LIFO batch:16
  HighMem zone: 0 pages, LIFO batch:1
DMI 2.3 present.
ACPI: RSDP (v000 TOSHIB                                    ) @ 0x000f0180
ACPI: RSDT (v001 TOSHIB 5100     0x20020408 TASM 0x04010000) @ 0x2ffd0000
ACPI: FADT (v002 TOSHIB 5100     0x20020408 TASM 0x04010000) @ 0x2ffd0058
ACPI: DBGP (v001 TOSHIB 5100     0x20020408 TASM 0x04010000) @ 0x2ffd00dc
ACPI: BOOT (v001 TOSHIB 5100     0x20020408 TASM 0x04010000) @ 0x2ffd0030
ACPI: DSDT (v001 TOSHIB 5100     0x20020408 MSFT 0x0100000a) @ 0x00000000
Built 1 zonelists
Kernel command line: ro root=/dev/hda5 hdc=ide-scsi rhgb
ide_setup: hdc=ide-scsi
No local APIC present or hardware disabled
Initializing CPU#0
PID hash table entries: 4096 (order 12: 32768 bytes)
Detected 1794.446 MHz processor.
Using tsc for high-res timesource
Console: colour VGA+ 80x25
Memory: 773808k/786240k available (2410k kernel code, 11684k reserved, 952k data, 240k init, 0k highmem)
Checking if this processor honours the WP bit even in supervisor mode... Ok.
Calibrating delay loop... 3538.94 BogoMIPS
Dentry cache hash table entries: 131072 (order: 7, 524288 bytes)
Inode-cache hash table entries: 65536 (order: 6, 262144 bytes)
Mount-cache hash table entries: 512 (order: 0, 4096 bytes)
CPU:     After generic identify, caps: 3febf9ff 00000000 00000000 00000000
CPU:     After vendor identify, caps: 3febf9ff 00000000 00000000 00000000
CPU: Trace cache: 12K uops, L1 D cache: 8K
CPU: L2 cache: 512K
CPU:     After all inits, caps: 3febf9ff 00000000 00000000 00000080
Intel machine check architecture supported.
Intel machine check reporting enabled on CPU#0.
CPU#0: Intel P4/Xeon Extended MCE MSRs (12) available
CPU#0: Thermal monitoring enabled
CPU: Intel(R) Pentium(R) 4 Mobile CPU 1.80GHz stepping 04
Enabling fast FPU save and restore... done.
Enabling unmasked SIMD FPU exception support... done.
Checking 'hlt' instruction... OK.
POSIX conformance testing by UNIFIX
NET: Registered protocol family 16
EISA bus registered
PCI: PCI BIOS revision 2.10 entry at 0xfcd8a, last bus=5
PCI: Using configuration type 1
mtrr: v2.0 (20020519)
ACPI: Subsystem revision 20040116
ACPI: IRQ9 SCI: Level Trigger.
ACPI: Interpreter enabled
ACPI: Using PIC for interrupt routing
ACPI: PCI Interrupt Link [LNKA] (IRQs 3 4 6 7 10 *11 12)
ACPI: PCI Interrupt Link [LNKB] (IRQs 3 4 6 7 10 11 12)
ACPI: PCI Interrupt Link [LNKC] (IRQs 3 4 *6 7 10 11 12)
ACPI: PCI Interrupt Link [LNKD] (IRQs 3 4 6 *7 10 11 12)
ACPI: PCI Interrupt Link [LNKE] (IRQs 3 *4 6 7 10 11 12)
ACPI: PCI Interrupt Link [LNKF] (IRQs 3 4 6 7 10 11 12)
ACPI: PCI Interrupt Link [LNKG] (IRQs *5)
ACPI: PCI Interrupt Link [LNKH] (IRQs 3 4 6 7 10 11 12)
ACPI: PCI Root Bridge [PCI0] (00:00)
PCI: Probing PCI hardware (bus 00)
Transparent bridge - 0000:00:1e.0
ACPI: PCI Interrupt Routing Table [\_SB_.PCI0._PRT]
ACPI: PCI Interrupt Routing Table [\_SB_.PCI0.PCIB._PRT]
ACPI: PCI Interrupt Routing Table [\_SB_.PCI0.PCI1._PRT]
ACPI: Power Resource [PFN0] (off)
ACPI: Power Resource [PFN1] (off)
Linux Plug and Play Support v0.97 (c) Adam Belay
Toshiba System Managment Mode driver v1.11 26/9/2001
drivers/usb/core/usb.c: registered new driver usbfs
drivers/usb/core/usb.c: registered new driver hub
ACPI: PCI Interrupt Link [LNKA] enabled at IRQ 11
ACPI: PCI Interrupt Link [LNKD] enabled at IRQ 7
ACPI: PCI Interrupt Link [LNKC] enabled at IRQ 6
ACPI: PCI Interrupt Link [LNKB] enabled at IRQ 10
ACPI: PCI Interrupt Link [LNKG] enabled at IRQ 5
ACPI: PCI Interrupt Link [LNKF] enabled at IRQ 11
ACPI: PCI Interrupt Link [LNKE] enabled at IRQ 4
ACPI: PCI Interrupt Link [LNKH] enabled at IRQ 10
PCI: Using ACPI for IRQ routing
PCI: if you experience problems, try using option 'pci=noacpi' or even 'acpi=off'
SBF: Simple Boot Flag extension found and enabled.
SBF: Setting boot flags 0x1
Machine check exception polling timer started.
Installing knfsd (copyright (C) 1996 okir@monad.swb.de).
NTFS driver 2.1.6 [Flags: R/W DEBUG].
udf: registering filesystem
Initializing Cryptographic API
ACPI: AC Adapter [ADP1] (on-line)
ACPI: Battery Slot [BAT1] (battery present)
ACPI: Power Button (FF) [PWRF]
ACPI: Lid Switch [LID]
ACPI: Fan [FAN0] (off)
ACPI: Fan [FAN1] (off)
ACPI: Processor [CPU0] (supports C1 C2 C3)
ACPI: Thermal Zone [THRM] (62 C)
toshiba_acpi: Toshiba Laptop ACPI Extras version 0.17
toshiba_acpi:     HCI method: \_SB_.VALD.GHCI
isapnp: Scanning for PnP cards...
isapnp: No Plug & Play device found
pty: 2048 Unix98 ptys configured
Linux agpgart interface v0.100 (c) Dave Jones
agpgart: Detected an Intel i845 Chipset.
agpgart: Maximum main memory to use for agp memory: 690M
agpgart: AGP aperture is 256M @ 0xe0000000
loop: loaded (max 8 devices)
Using anticipatory io scheduler
nbd: registered device at major 43
Uniform Multi-Platform E-IDE driver Revision: 7.00alpha2
ide: Assuming 33MHz system bus speed for PIO modes; override with idebus=xx
ICH3M: IDE controller at PCI slot 0000:00:1f.1
ICH3M: chipset revision 2
ICH3M: not 100% native mode: will probe irqs later
    ide0: BM-DMA at 0xcfa0-0xcfa7, BIOS settings: hda:DMA, hdb:pio
    ide1: BM-DMA at 0xcfa8-0xcfaf, BIOS settings: hdc:DMA, hdd:pio
hda: TOSHIBA MK6021GAS, ATA DISK drive
ide0 at 0x1f0-0x1f7,0x3f6 on irq 14
hdc: UJDA730 DVD/CDRW, ATAPI CD/DVD-ROM drive
ide1 at 0x170-0x177,0x376 on irq 15
hda: max request size: 128KiB
hda: 117210240 sectors (60011 MB), CHS=65535/16/63, UDMA(100)
 hda: hda1 hda2 hda3 hda4 < hda5 hda6 hda7 >
drivers/usb/host/uhci-hcd.c: USB Universal Host Controller Interface driver v2.1
uhci_hcd 0000:00:1d.0: UHCI Host Controller
PCI: Setting latency timer of device 0000:00:1d.0 to 64
uhci_hcd 0000:00:1d.0: irq 11, io base 0000efe0
uhci_hcd 0000:00:1d.0: new USB bus registered, assigned bus number 1
hub 1-0:1.0: USB hub found
hub 1-0:1.0: 2 ports detected
uhci_hcd 0000:00:1d.1: UHCI Host Controller
PCI: Setting latency timer of device 0000:00:1d.1 to 64
uhci_hcd 0000:00:1d.1: irq 7, io base 0000ef80
uhci_hcd 0000:00:1d.1: new USB bus registered, assigned bus number 2
hub 2-0:1.0: USB hub found
hub 2-0:1.0: 2 ports detected
PCI: Enabling device 0000:00:1d.2 (0000 -> 0001)
uhci_hcd 0000:00:1d.2: UHCI Host Controller
PCI: Setting latency timer of device 0000:00:1d.2 to 64
uhci_hcd 0000:00:1d.2: irq 6, io base 00001000
uhci_hcd 0000:00:1d.2: new USB bus registered, assigned bus number 3
hub 3-0:1.0: USB hub found
hub 3-0:1.0: 2 ports detected
mice: PS/2 mouse device common for all mice
serio: i8042 AUX port at 0x60,0x64 irq 12
serio: i8042 KBD port at 0x60,0x64 irq 1
input: AT Translated Set 2 keyboard on isa0060/serio0
EISA: Probing bus 0 at eisa0
oprofile: using NMI timer interrupt.
NET: Registered protocol family 2
IP: routing cache hash table of 8192 buckets, 64Kbytes
TCP: Hash tables configured (established 262144 bind 65536)
NET: Registered protocol family 1
NET: Registered protocol family 17
ACPI: (supports S0 S3 S4 S5)
kjournald starting.  Commit interval 5 seconds
EXT3-fs: mounted filesystem with ordered data mode.
VFS: Mounted root (ext3 filesystem) readonly.
Freeing unused kernel memory: 240k freed
usb 2-2: new full speed USB device using address 2
drivers/usb/core/usb.c: registered new driver hiddev
input: USB HID v1.00 Mouse [Synaptics Inc. Synaptics cPad] on usb-0000:00:1d.1-2
drivers/usb/core/usb.c: registered new driver hid
drivers/usb/input/hid-core.c: v2.0:USB HID core driver
atkbd.c: Unknown key released (translated set 2, code 0x7a on isa0060/serio0).
atkbd.c: This is an XFree86 bug. It shouldn't access hardware directly.
atkbd.c: Unknown key released (translated set 2, code 0x7a on isa0060/serio0).
atkbd.c: This is an XFree86 bug. It shouldn't access hardware directly.
Real Time Clock Driver v1.12
EXT3 FS on hda5, internal journal
Adding 1028152k swap on /dev/hda3.  Priority:-1 extents:1
kjournald starting.  Commit interval 5 seconds
EXT3 FS on hda2, internal journal
EXT3-fs: mounted filesystem with ordered data mode.
kjournald starting.  Commit interval 5 seconds
EXT3 FS on hda6, internal journal
EXT3-fs: mounted filesystem with ordered data mode.
NTFS volume version 3.1.
SCSI subsystem initialized
ide-scsi is deprecated for cd burning! Use ide-cd and give dev=/dev/hdX as device
scsi0 : SCSI host adapter emulation for IDE ATAPI devices
  Vendor: MATSHITA  Model: UJDA730 DVD/CDRW  Rev: 1.00
  Type:   CD-ROM                             ANSI SCSI revision: 02
sr0: scsi3-mmc drive: 24x/24x writer cd/rw xa/form2 cdda tray
Uniform CD-ROM driver Revision: 3.20
Attached scsi CD-ROM sr0 at scsi0, channel 0, id 0, lun 0
IA-32 Microcode Update Driver: v1.13 <tigran@veritas.com>
microcode: error! Bad data in microcode data file
microcode: Error in the microcode data
ip_tables: (C) 2000-2002 Netfilter core team
Intel(R) PRO/100 Network Driver - version 2.3.36-k1
Copyright (c) 2003 Intel Corporation

e100: selftest OK.
e100: eth0: Intel(R) PRO/100 Network Connection
  Hardware receive checksums enabled

ip_tables: (C) 2000-2002 Netfilter core team
e100: eth0 NIC Link is Up 10 Mbps Half duplex
Linux Kernel Card Services
  options:  [pci] [cardbus] [pm]
PCI: Enabling device 0000:02:0a.0 (0000 -> 0002)
Yenta: CardBus bridge found at 0000:02:0a.0 [12a3:ab01]
Yenta: Using CSCINT to route CSC interrupts to PCI
Yenta: Routing CardBus interrupts to PCI
Yenta: ISA IRQ mask 0x0000, PCI irq 10
Socket status: 30000010
PCI: Enabling device 0000:02:0b.0 (0000 -> 0002)
Yenta: CardBus bridge found at 0000:02:0b.0 [1179:0001]
Yenta: ISA IRQ mask 0x0008, PCI irq 11
Socket status: 30000007
PCI: Enabling device 0000:02:0b.1 (0000 -> 0002)
Yenta: CardBus bridge found at 0000:02:0b.1 [1179:0001]
Yenta: ISA IRQ mask 0x0008, PCI irq 10
Socket status: 30000007
cs: IO port probe 0x0c00-0x0cff: clean.
cs: IO port probe 0x0100-0x04ff: excluding 0x1e0-0x1e7 0x3c0-0x3df 0x4d0-0x4d7
cs: IO port probe 0x0a00-0x0aff: clean.
cs: memory probe 0xa0000000-0xa0ffffff: clean.
UDF-fs DEBUG fs/udf/lowlevel.c:57:udf_get_last_session: XA disk: no, vol_desc_start=0
UDF-fs DEBUG fs/udf/super.c:1544:udf_fill_super: Multi-session=0
UDF-fs DEBUG fs/udf/super.c:532:udf_vrs: Starting at sector 16 (2048 byte sectors)
orinoco.c 0.13e (David Gibson <hermes@gibson.dropbear.id.au> and others)
orinoco_cs.c 0.13e (David Gibson <hermes@gibson.dropbear.id.au> and others)
eth1: Station identity 001f:0001:0008:000a
eth1: Looks like a Lucent/Agere firmware version 8.10
eth1: Ad-hoc demo mode supported
eth1: IEEE standard IBSS ad-hoc mode supported
eth1: WEP supported, 104-bit key
eth1: MAC address 00:02:2D:6B:20:E9
eth1: Station name "HERMES I"
eth1: ready
eth1: index 0x01: Vcc 3.3, irq 10, io 0x0100-0x013f
UDF-fs DEBUG fs/udf/super.c:559:udf_vrs: ISO9660 Primary Volume Descriptor found
UDF-fs DEBUG fs/udf/super.c:562:udf_vrs: ISO9660 Supplementary Volume Descriptor found
UDF-fs DEBUG fs/udf/super.c:568:udf_vrs: ISO9660 Volume Descriptor Set Terminator found
UDF-fs: No VRS found
ISO 9660 Extensions: Microsoft Joliet Level 3
ISO 9660 Extensions: RRIP_1991A
irda_init()
NET: Registered protocol family 23
lp: driver loaded but no devices found
ohci1394: $Rev: 1097 $ Ben Collins <bcollins@debian.org>
PCI: Enabling device 0000:02:07.0 (0000 -> 0002)
PCI: Setting latency timer of device 0000:02:07.0 to 64
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Runaway loop while stopping context: ...
ohci1394: fw-host0: Runaway loop while stopping context: ...
ohci1394: fw-host0: Runaway loop while stopping context: ...
ohci1394: fw-host0: Runaway loop while stopping context: ...
ohci1394: fw-host0: OHCI-1394 165.165 (PCI): IRQ=[11]  MMIO=[30000800-30000fff]  Max Packet=[65536]
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
sbp2: $Rev: 1096 $ Ben Collins <bcollins@debian.org>
raw1394: /dev/raw1394 device initialized
atkbd.c: Unknown key released (translated set 2, code 0x7a on isa0060/serio0).
atkbd.c: This is an XFree86 bug. It shouldn't access hardware directly.
atkbd.c: Unknown key released (translated set 2, code 0x7a on isa0060/serio0).
atkbd.c: This is an XFree86 bug. It shouldn't access hardware directly.
PCI: Enabling device 0000:00:1f.5 (0000 -> 0001)
PCI: Setting latency timer of device 0000:00:1f.5 to 64
MC'97 1 converters and GPIO not ready (0xf200)
intel8x0_measure_ac97_clock: measured 49315 usecs
intel8x0: clocking to 48000
::::::::::::::
dmesg-263rc4-sbp2_1130.txt
::::::::::::::
Linux version 2.6.3-rc4 (root@noone.notme.org) (gcc version 3.3.2 20031022 (Red Hat Linux 3.3.2-1)) #1 Tue Feb 17 15:48:48 CST 2004
BIOS-provided physical RAM map:
 BIOS-e820: 0000000000000000 - 000000000009fc00 (usable)
 BIOS-e820: 000000000009fc00 - 00000000000a0000 (reserved)
 BIOS-e820: 00000000000e0000 - 00000000000eee00 (reserved)
 BIOS-e820: 00000000000eee00 - 00000000000ef000 (ACPI NVS)
 BIOS-e820: 00000000000ef000 - 0000000000100000 (reserved)
 BIOS-e820: 0000000000100000 - 000000002ffd0000 (usable)
 BIOS-e820: 000000002ffd0000 - 000000002ffe0000 (ACPI data)
 BIOS-e820: 000000002ffe0000 - 0000000030000000 (reserved)
 BIOS-e820: 00000000feda0000 - 00000000fedc0000 (reserved)
 BIOS-e820: 00000000ffb80000 - 00000000ffc00000 (reserved)
 BIOS-e820: 00000000fff80000 - 0000000100000000 (reserved)
767MB LOWMEM available.
On node 0 totalpages: 196560
  DMA zone: 4096 pages, LIFO batch:1
  Normal zone: 192464 pages, LIFO batch:16
  HighMem zone: 0 pages, LIFO batch:1
DMI 2.3 present.
ACPI: RSDP (v000 TOSHIB                                    ) @ 0x000f0180
ACPI: RSDT (v001 TOSHIB 5100     0x20020408 TASM 0x04010000) @ 0x2ffd0000
ACPI: FADT (v002 TOSHIB 5100     0x20020408 TASM 0x04010000) @ 0x2ffd0058
ACPI: DBGP (v001 TOSHIB 5100     0x20020408 TASM 0x04010000) @ 0x2ffd00dc
ACPI: BOOT (v001 TOSHIB 5100     0x20020408 TASM 0x04010000) @ 0x2ffd0030
ACPI: DSDT (v001 TOSHIB 5100     0x20020408 MSFT 0x0100000a) @ 0x00000000
Built 1 zonelists
Kernel command line: ro root=/dev/hda5 hdc=ide-scsi rhgb vga=0x31c
ide_setup: hdc=ide-scsi
No local APIC present or hardware disabled
Initializing CPU#0
PID hash table entries: 4096 (order 12: 32768 bytes)
Detected 1794.380 MHz processor.
Using tsc for high-res timesource
Console: colour VGA+ 80x60
Memory: 773808k/786240k available (2410k kernel code, 11688k reserved, 952k data, 240k init, 0k highmem)
Checking if this processor honours the WP bit even in supervisor mode... Ok.
Calibrating delay loop... 3547.13 BogoMIPS
Dentry cache hash table entries: 131072 (order: 7, 524288 bytes)
Inode-cache hash table entries: 65536 (order: 6, 262144 bytes)
Mount-cache hash table entries: 512 (order: 0, 4096 bytes)
CPU:     After generic identify, caps: 3febf9ff 00000000 00000000 00000000
CPU:     After vendor identify, caps: 3febf9ff 00000000 00000000 00000000
CPU: Trace cache: 12K uops, L1 D cache: 8K
CPU: L2 cache: 512K
CPU:     After all inits, caps: 3febf9ff 00000000 00000000 00000080
Intel machine check architecture supported.
Intel machine check reporting enabled on CPU#0.
CPU#0: Intel P4/Xeon Extended MCE MSRs (12) available
CPU#0: Thermal monitoring enabled
CPU: Intel(R) Pentium(R) 4 Mobile CPU 1.80GHz stepping 04
Enabling fast FPU save and restore... done.
Enabling unmasked SIMD FPU exception support... done.
Checking 'hlt' instruction... OK.
POSIX conformance testing by UNIFIX
NET: Registered protocol family 16
EISA bus registered
PCI: PCI BIOS revision 2.10 entry at 0xfcd8a, last bus=5
PCI: Using configuration type 1
mtrr: v2.0 (20020519)
ACPI: Subsystem revision 20040116
ACPI: IRQ9 SCI: Level Trigger.
ACPI: Interpreter enabled
ACPI: Using PIC for interrupt routing
ACPI: PCI Interrupt Link [LNKA] (IRQs 3 4 6 7 10 *11 12)
ACPI: PCI Interrupt Link [LNKB] (IRQs 3 4 6 7 10 11 12)
ACPI: PCI Interrupt Link [LNKC] (IRQs 3 4 *6 7 10 11 12)
ACPI: PCI Interrupt Link [LNKD] (IRQs 3 4 6 *7 10 11 12)
ACPI: PCI Interrupt Link [LNKE] (IRQs 3 *4 6 7 10 11 12)
ACPI: PCI Interrupt Link [LNKF] (IRQs 3 4 6 7 10 11 12)
ACPI: PCI Interrupt Link [LNKG] (IRQs *5)
ACPI: PCI Interrupt Link [LNKH] (IRQs 3 4 6 7 10 11 12)
ACPI: PCI Root Bridge [PCI0] (00:00)
PCI: Probing PCI hardware (bus 00)
Transparent bridge - 0000:00:1e.0
ACPI: PCI Interrupt Routing Table [\_SB_.PCI0._PRT]
ACPI: PCI Interrupt Routing Table [\_SB_.PCI0.PCIB._PRT]
ACPI: PCI Interrupt Routing Table [\_SB_.PCI0.PCI1._PRT]
ACPI: Power Resource [PFN0] (off)
ACPI: Power Resource [PFN1] (off)
Linux Plug and Play Support v0.97 (c) Adam Belay
Toshiba System Managment Mode driver v1.11 26/9/2001
drivers/usb/core/usb.c: registered new driver usbfs
drivers/usb/core/usb.c: registered new driver hub
ACPI: PCI Interrupt Link [LNKA] enabled at IRQ 11
ACPI: PCI Interrupt Link [LNKD] enabled at IRQ 7
ACPI: PCI Interrupt Link [LNKC] enabled at IRQ 6
ACPI: PCI Interrupt Link [LNKB] enabled at IRQ 10
ACPI: PCI Interrupt Link [LNKG] enabled at IRQ 5
ACPI: PCI Interrupt Link [LNKF] enabled at IRQ 11
ACPI: PCI Interrupt Link [LNKE] enabled at IRQ 4
ACPI: PCI Interrupt Link [LNKH] enabled at IRQ 10
PCI: Using ACPI for IRQ routing
PCI: if you experience problems, try using option 'pci=noacpi' or even 'acpi=off'
SBF: Simple Boot Flag extension found and enabled.
SBF: Setting boot flags 0x1
Machine check exception polling timer started.
Installing knfsd (copyright (C) 1996 okir@monad.swb.de).
NTFS driver 2.1.6 [Flags: R/W DEBUG].
udf: registering filesystem
Initializing Cryptographic API
ACPI: AC Adapter [ADP1] (on-line)
ACPI: Battery Slot [BAT1] (battery present)
ACPI: Power Button (FF) [PWRF]
ACPI: Lid Switch [LID]
ACPI: Fan [FAN0] (off)
ACPI: Fan [FAN1] (off)
ACPI: Processor [CPU0] (supports C1 C2 C3)
ACPI: Thermal Zone [THRM] (70 C)
toshiba_acpi: Toshiba Laptop ACPI Extras version 0.17
toshiba_acpi:     HCI method: \_SB_.VALD.GHCI
isapnp: Scanning for PnP cards...
isapnp: No Plug & Play device found
pty: 2048 Unix98 ptys configured
Linux agpgart interface v0.100 (c) Dave Jones
agpgart: Detected an Intel i845 Chipset.
agpgart: Maximum main memory to use for agp memory: 690M
agpgart: AGP aperture is 256M @ 0xe0000000
loop: loaded (max 8 devices)
Using anticipatory io scheduler
nbd: registered device at major 43
Uniform Multi-Platform E-IDE driver Revision: 7.00alpha2
ide: Assuming 33MHz system bus speed for PIO modes; override with idebus=xx
ICH3M: IDE controller at PCI slot 0000:00:1f.1
ICH3M: chipset revision 2
ICH3M: not 100% native mode: will probe irqs later
    ide0: BM-DMA at 0xcfa0-0xcfa7, BIOS settings: hda:DMA, hdb:pio
    ide1: BM-DMA at 0xcfa8-0xcfaf, BIOS settings: hdc:DMA, hdd:pio
hda: TOSHIBA MK6021GAS, ATA DISK drive
ide0 at 0x1f0-0x1f7,0x3f6 on irq 14
hdc: UJDA730 DVD/CDRW, ATAPI CD/DVD-ROM drive
ide1 at 0x170-0x177,0x376 on irq 15
hda: max request size: 128KiB
hda: 117210240 sectors (60011 MB), CHS=65535/16/63, UDMA(100)
 hda: hda1 hda2 hda3 hda4 < hda5 hda6 hda7 >
drivers/usb/host/uhci-hcd.c: USB Universal Host Controller Interface driver v2.1
uhci_hcd 0000:00:1d.0: UHCI Host Controller
PCI: Setting latency timer of device 0000:00:1d.0 to 64
uhci_hcd 0000:00:1d.0: irq 11, io base 0000efe0
uhci_hcd 0000:00:1d.0: new USB bus registered, assigned bus number 1
hub 1-0:1.0: USB hub found
hub 1-0:1.0: 2 ports detected
uhci_hcd 0000:00:1d.1: UHCI Host Controller
PCI: Setting latency timer of device 0000:00:1d.1 to 64
uhci_hcd 0000:00:1d.1: irq 7, io base 0000ef80
uhci_hcd 0000:00:1d.1: new USB bus registered, assigned bus number 2
hub 2-0:1.0: USB hub found
hub 2-0:1.0: 2 ports detected
PCI: Enabling device 0000:00:1d.2 (0000 -> 0001)
uhci_hcd 0000:00:1d.2: UHCI Host Controller
PCI: Setting latency timer of device 0000:00:1d.2 to 64
uhci_hcd 0000:00:1d.2: irq 6, io base 00001000
uhci_hcd 0000:00:1d.2: new USB bus registered, assigned bus number 3
hub 3-0:1.0: USB hub found
hub 3-0:1.0: 2 ports detected
mice: PS/2 mouse device common for all mice
serio: i8042 AUX port at 0x60,0x64 irq 12
serio: i8042 KBD port at 0x60,0x64 irq 1
input: AT Translated Set 2 keyboard on isa0060/serio0
EISA: Probing bus 0 at eisa0
oprofile: using NMI timer interrupt.
NET: Registered protocol family 2
IP: routing cache hash table of 8192 buckets, 64Kbytes
TCP: Hash tables configured (established 262144 bind 65536)
NET: Registered protocol family 1
NET: Registered protocol family 17
ACPI: (supports S0 S3 S4 S5)
kjournald starting.  Commit interval 5 seconds
EXT3-fs: mounted filesystem with ordered data mode.
VFS: Mounted root (ext3 filesystem) readonly.
Freeing unused kernel memory: 240k freed
usb 2-2: new full speed USB device using address 2
drivers/usb/core/usb.c: registered new driver hiddev
input: USB HID v1.00 Mouse [Synaptics Inc. Synaptics cPad] on usb-0000:00:1d.1-2
drivers/usb/core/usb.c: registered new driver hid
drivers/usb/input/hid-core.c: v2.0:USB HID core driver
atkbd.c: Unknown key released (translated set 2, code 0x7a on isa0060/serio0).
atkbd.c: This is an XFree86 bug. It shouldn't access hardware directly.
atkbd.c: Unknown key released (translated set 2, code 0x7a on isa0060/serio0).
atkbd.c: This is an XFree86 bug. It shouldn't access hardware directly.
Real Time Clock Driver v1.12
EXT3 FS on hda5, internal journal
Adding 1028152k swap on /dev/hda3.  Priority:-1 extents:1
kjournald starting.  Commit interval 5 seconds
EXT3 FS on hda2, internal journal
EXT3-fs: mounted filesystem with ordered data mode.
kjournald starting.  Commit interval 5 seconds
EXT3 FS on hda6, internal journal
EXT3-fs: mounted filesystem with ordered data mode.
NTFS volume version 3.1.
SCSI subsystem initialized
ide-scsi is deprecated for cd burning! Use ide-cd and give dev=/dev/hdX as device
scsi0 : SCSI host adapter emulation for IDE ATAPI devices
  Vendor: MATSHITA  Model: UJDA730 DVD/CDRW  Rev: 1.00
  Type:   CD-ROM                             ANSI SCSI revision: 02
sr0: scsi3-mmc drive: 24x/24x writer cd/rw xa/form2 cdda tray
Uniform CD-ROM driver Revision: 3.20
Attached scsi CD-ROM sr0 at scsi0, channel 0, id 0, lun 0
IA-32 Microcode Update Driver: v1.13 <tigran@veritas.com>
microcode: error! Bad data in microcode data file
microcode: Error in the microcode data
ip_tables: (C) 2000-2002 Netfilter core team
Intel(R) PRO/100 Network Driver - version 2.3.36-k1
Copyright (c) 2003 Intel Corporation

e100: selftest OK.
e100: eth0: Intel(R) PRO/100 Network Connection
  Hardware receive checksums enabled

ip_tables: (C) 2000-2002 Netfilter core team
e100: eth0 NIC Link is Up 10 Mbps Half duplex
Linux Kernel Card Services
  options:  [pci] [cardbus] [pm]
PCI: Enabling device 0000:02:0a.0 (0000 -> 0002)
Yenta: CardBus bridge found at 0000:02:0a.0 [12a3:ab01]
Yenta: Using CSCINT to route CSC interrupts to PCI
Yenta: Routing CardBus interrupts to PCI
Yenta: ISA IRQ mask 0x0000, PCI irq 10
Socket status: 30000010
PCI: Enabling device 0000:02:0b.0 (0000 -> 0002)
Yenta: CardBus bridge found at 0000:02:0b.0 [1179:0001]
Yenta: ISA IRQ mask 0x0008, PCI irq 11
Socket status: 30000007
PCI: Enabling device 0000:02:0b.1 (0000 -> 0002)
Yenta: CardBus bridge found at 0000:02:0b.1 [1179:0001]
Yenta: ISA IRQ mask 0x0008, PCI irq 10
Socket status: 30000007
cs: IO port probe 0x0c00-0x0cff: clean.
cs: IO port probe 0x0100-0x04ff: excluding 0x1e0-0x1e7 0x3c0-0x3df 0x4d0-0x4d7
cs: IO port probe 0x0a00-0x0aff: clean.
cs: memory probe 0xa0000000-0xa0ffffff: clean.
UDF-fs DEBUG fs/udf/lowlevel.c:57:udf_get_last_session: XA disk: no, vol_desc_start=0
UDF-fs DEBUG fs/udf/super.c:1544:udf_fill_super: Multi-session=0
UDF-fs DEBUG fs/udf/super.c:532:udf_vrs: Starting at sector 16 (2048 byte sectors)
orinoco.c 0.13e (David Gibson <hermes@gibson.dropbear.id.au> and others)
orinoco_cs.c 0.13e (David Gibson <hermes@gibson.dropbear.id.au> and others)
eth1: Station identity 001f:0001:0008:000a
eth1: Looks like a Lucent/Agere firmware version 8.10
eth1: Ad-hoc demo mode supported
eth1: IEEE standard IBSS ad-hoc mode supported
eth1: WEP supported, 104-bit key
eth1: MAC address 00:02:2D:6B:20:E9
eth1: Station name "HERMES I"
eth1: ready
eth1: index 0x01: Vcc 3.3, irq 10, io 0x0100-0x013f
UDF-fs DEBUG fs/udf/super.c:559:udf_vrs: ISO9660 Primary Volume Descriptor found
UDF-fs DEBUG fs/udf/super.c:562:udf_vrs: ISO9660 Supplementary Volume Descriptor found
UDF-fs DEBUG fs/udf/super.c:568:udf_vrs: ISO9660 Volume Descriptor Set Terminator found
UDF-fs: No VRS found
ISO 9660 Extensions: Microsoft Joliet Level 3
ISO 9660 Extensions: RRIP_1991A
irda_init()
NET: Registered protocol family 23
lp: driver loaded but no devices found
ohci1394: $Rev: 1131 $ Ben Collins <bcollins@debian.org>
PCI: Enabling device 0000:02:07.0 (0000 -> 0002)
PCI: Setting latency timer of device 0000:02:07.0 to 64
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Runaway loop while stopping context: ...
ohci1394: fw-host0: Runaway loop while stopping context: ...
ohci1394: fw-host0: Runaway loop while stopping context: ...
ohci1394: fw-host0: Runaway loop while stopping context: ...
ohci1394: fw-host0: OHCI-1394 165.165 (PCI): IRQ=[11]  MMIO=[30000800-30000fff]  Max Packet=[65536]
sbp2: $Rev: 1130 $ Ben Collins <bcollins@debian.org>
raw1394: /dev/raw1394 device initialized
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
atkbd.c: Unknown key released (translated set 2, code 0x7a on isa0060/serio0).
atkbd.c: This is an XFree86 bug. It shouldn't access hardware directly.
atkbd.c: Unknown key released (translated set 2, code 0x7a on isa0060/serio0).
atkbd.c: This is an XFree86 bug. It shouldn't access hardware directly.
PCI: Enabling device 0000:00:1f.5 (0000 -> 0001)
PCI: Setting latency timer of device 0000:00:1f.5 to 64
MC'97 1 converters and GPIO not ready (0xf200)
intel8x0_measure_ac97_clock: measured 49420 usecs
intel8x0: clocking to 48000

--0-1364067076-1077069240=:46165
Content-Type: text/plain; name="messages.txt"
Content-Disposition: inline; filename="messages.txt"
Content-Description: messages.txt

::::::::::::::
messages-263rc4-sbp2_1096.txt
::::::::::::::
Feb 17 14:11:05 noone syslogd 1.4.1: restart.
Feb 17 14:11:06 noone syslog: syslogd startup succeeded
Feb 17 14:11:06 noone syslog: klogd startup succeeded
Feb 17 14:11:06 noone kernel: klogd 1.4.1, log source = /proc/kmsg started.
Feb 17 14:11:06 noone kernel: Linux version 2.6.3-rc4 (root@noone.notme.org) (gcc version 3.3.2 20031022 (Red Hat Linux 3.3.2-1)) #1 Tue Feb 17 13:52:22 CST 2004
Feb 17 14:11:06 noone kernel: BIOS-provided physical RAM map:
Feb 17 14:11:06 noone kernel:  BIOS-e820: 0000000000000000 - 000000000009fc00 (usable)
Feb 17 14:11:06 noone kernel:  BIOS-e820: 000000000009fc00 - 00000000000a0000 (reserved)
Feb 17 14:11:06 noone kernel:  BIOS-e820: 00000000000e0000 - 00000000000eee00 (reserved)
Feb 17 14:11:06 noone kernel:  BIOS-e820: 00000000000eee00 - 00000000000ef000 (ACPI NVS)
Feb 17 14:11:06 noone kernel:  BIOS-e820: 00000000000ef000 - 0000000000100000 (reserved)
Feb 17 14:11:06 noone kernel:  BIOS-e820: 0000000000100000 - 000000002ffd0000 (usable)
Feb 17 14:11:06 noone kernel:  BIOS-e820: 000000002ffd0000 - 000000002ffe0000 (ACPI data)
Feb 17 14:11:06 noone kernel:  BIOS-e820: 000000002ffe0000 - 0000000030000000 (reserved)
Feb 17 14:11:06 noone irqbalance: irqbalance startup succeeded
Feb 17 14:11:06 noone kernel:  BIOS-e820: 00000000feda0000 - 00000000fedc0000 (reserved)
Feb 17 14:11:06 noone kernel:  BIOS-e820: 00000000ffb80000 - 00000000ffc00000 (reserved)
Feb 17 14:11:06 noone kernel:  BIOS-e820: 00000000fff80000 - 0000000100000000 (reserved)
Feb 17 14:11:06 noone kernel: 767MB LOWMEM available.
Feb 17 14:11:06 noone kernel: On node 0 totalpages: 196560
Feb 17 14:11:06 noone kernel:   DMA zone: 4096 pages, LIFO batch:1
Feb 17 14:11:06 noone portmap: portmap startup succeeded
Feb 17 14:11:06 noone kernel:   Normal zone: 192464 pages, LIFO batch:16
Feb 17 14:11:06 noone kernel:   HighMem zone: 0 pages, LIFO batch:1
Feb 17 14:11:06 noone kernel: DMI 2.3 present.
Feb 17 14:11:06 noone kernel: ACPI: RSDP (v000 TOSHIB                                    ) @ 0x000f0180
Feb 17 14:11:06 noone random: Initializing random number generator:  succeeded
Feb 17 14:11:06 noone kernel: ACPI: RSDT (v001 TOSHIB 5100     0x20020408 TASM 0x04010000) @ 0x2ffd0000
Feb 17 14:11:06 noone kernel: ACPI: FADT (v002 TOSHIB 5100     0x20020408 TASM 0x04010000) @ 0x2ffd0058
Feb 17 14:11:06 noone kernel: ACPI: DBGP (v001 TOSHIB 5100     0x20020408 TASM 0x04010000) @ 0x2ffd00dc
Feb 17 14:11:06 noone pcmcia: Starting PCMCIA services:
Feb 17 14:11:07 noone kernel: ACPI: BOOT (v001 TOSHIB 5100     0x20020408 TASM 0x04010000) @ 0x2ffd0030
Feb 17 14:11:07 noone kernel: ACPI: DSDT (v001 TOSHIB 5100     0x20020408 MSFT 0x0100000a) @ 0x00000000
Feb 17 14:11:07 noone kernel: Built 1 zonelists
Feb 17 14:11:07 noone kernel: Kernel command line: ro root=/dev/hda5 hdc=ide-scsi rhgb
Feb 17 14:11:07 noone kernel: ide_setup: hdc=ide-scsi
Feb 17 14:11:07 noone kernel: No local APIC present or hardware disabled
Feb 17 14:11:07 noone kernel: Initializing CPU#0
Feb 17 14:11:07 noone kernel: PID hash table entries: 4096 (order 12: 32768 bytes)
Feb 17 14:11:07 noone kernel: Detected 1794.446 MHz processor.
Feb 17 14:11:07 noone kernel: Using tsc for high-res timesource
Feb 17 14:11:07 noone kernel: Console: colour VGA+ 80x25
Feb 17 14:11:07 noone kernel: Memory: 773808k/786240k available (2410k kernel code, 11684k reserved, 952k data, 240k init, 0k highmem)
Feb 17 14:11:07 noone kernel: Checking if this processor honours the WP bit even in supervisor mode... Ok.
Feb 17 14:11:07 noone kernel: Calibrating delay loop... 3538.94 BogoMIPS
Feb 17 14:11:07 noone kernel: Dentry cache hash table entries: 131072 (order: 7, 524288 bytes)
Feb 17 14:11:07 noone kernel: Inode-cache hash table entries: 65536 (order: 6, 262144 bytes)
Feb 17 14:11:07 noone kernel: Mount-cache hash table entries: 512 (order: 0, 4096 bytes)
Feb 17 14:11:07 noone kernel: CPU: Trace cache: 12K uops, L1 D cache: 8K
Feb 17 14:11:07 noone kernel: CPU: L2 cache: 512K
Feb 17 14:11:07 noone kernel: Intel machine check architecture supported.
Feb 17 14:11:07 noone kernel: Intel machine check reporting enabled on CPU#0.
Feb 17 14:11:07 noone kernel: CPU#0: Intel P4/Xeon Extended MCE MSRs (12) available
Feb 17 14:11:07 noone kernel: CPU#0: Thermal monitoring enabled
Feb 17 14:11:07 noone kernel: CPU: Intel(R) Pentium(R) 4 Mobile CPU 1.80GHz stepping 04
Feb 17 14:11:07 noone kernel: Enabling fast FPU save and restore... done.
Feb 17 14:11:07 noone kernel: Enabling unmasked SIMD FPU exception support... done.
Feb 17 14:11:07 noone kernel: Checking 'hlt' instruction... OK.
Feb 17 14:11:07 noone kernel: POSIX conformance testing by UNIFIX
Feb 17 14:11:07 noone kernel: NET: Registered protocol family 16
Feb 17 14:11:07 noone kernel: EISA bus registered
Feb 17 14:11:07 noone kernel: PCI: PCI BIOS revision 2.10 entry at 0xfcd8a, last bus=5
Feb 17 14:11:07 noone kernel: PCI: Using configuration type 1
Feb 17 14:11:07 noone kernel: mtrr: v2.0 (20020519)
Feb 17 14:11:07 noone kernel: ACPI: Subsystem revision 20040116
Feb 17 14:11:07 noone kernel: ACPI: IRQ9 SCI: Level Trigger.
Feb 17 14:11:07 noone kernel: ACPI: Interpreter enabled
Feb 17 14:11:07 noone kernel: ACPI: Using PIC for interrupt routing
Feb 17 14:11:07 noone kernel: ACPI: PCI Interrupt Link [LNKA] (IRQs 3 4 6 7 10 *11 12)
Feb 17 14:11:07 noone kernel: ACPI: PCI Interrupt Link [LNKB] (IRQs 3 4 6 7 10 11 12)
Feb 17 14:11:07 noone kernel: ACPI: PCI Interrupt Link [LNKC] (IRQs 3 4 *6 7 10 11 12)
Feb 17 14:11:07 noone kernel: ACPI: PCI Interrupt Link [LNKD] (IRQs 3 4 6 *7 10 11 12)
Feb 17 14:11:07 noone kernel: ACPI: PCI Interrupt Link [LNKE] (IRQs 3 *4 6 7 10 11 12)
Feb 17 14:11:07 noone kernel: ACPI: PCI Interrupt Link [LNKF] (IRQs 3 4 6 7 10 11 12)
Feb 17 14:11:07 noone kernel: ACPI: PCI Interrupt Link [LNKG] (IRQs *5)
Feb 17 14:11:07 noone kernel: ACPI: PCI Interrupt Link [LNKH] (IRQs 3 4 6 7 10 11 12)
Feb 17 14:11:07 noone kernel: ACPI: PCI Root Bridge [PCI0] (00:00)
Feb 17 14:11:07 noone kernel: PCI: Probing PCI hardware (bus 00)
Feb 17 14:11:07 noone kernel: Transparent bridge - 0000:00:1e.0
Feb 17 14:11:07 noone kernel: ACPI: Power Resource [PFN0] (off)
Feb 17 14:11:07 noone kernel: ACPI: Power Resource [PFN1] (off)
Feb 17 14:11:07 noone kernel: Linux Plug and Play Support v0.97 (c) Adam Belay
Feb 17 14:11:07 noone kernel: Toshiba System Managment Mode driver v1.11 26/9/2001
Feb 17 14:11:07 noone kernel: drivers/usb/core/usb.c: registered new driver usbfs
Feb 17 14:11:07 noone kernel: drivers/usb/core/usb.c: registered new driver hub
Feb 17 14:11:07 noone kernel: ACPI: PCI Interrupt Link [LNKA] enabled at IRQ 11
Feb 17 14:11:07 noone kernel: ACPI: PCI Interrupt Link [LNKD] enabled at IRQ 7
Feb 17 14:11:07 noone kernel: ACPI: PCI Interrupt Link [LNKC] enabled at IRQ 6
Feb 17 14:11:07 noone kernel: ACPI: PCI Interrupt Link [LNKB] enabled at IRQ 10
Feb 17 14:11:07 noone kernel: ACPI: PCI Interrupt Link [LNKG] enabled at IRQ 5
Feb 17 14:11:07 noone kernel: ACPI: PCI Interrupt Link [LNKF] enabled at IRQ 11
Feb 17 14:11:07 noone kernel: ACPI: PCI Interrupt Link [LNKE] enabled at IRQ 4
Feb 17 14:11:07 noone kernel: ACPI: PCI Interrupt Link [LNKH] enabled at IRQ 10
Feb 17 14:11:07 noone kernel: PCI: Using ACPI for IRQ routing
Feb 17 14:11:07 noone kernel: PCI: if you experience problems, try using option 'pci=noacpi' or even 'acpi=off'
Feb 17 14:11:07 noone kernel: SBF: Simple Boot Flag extension found and enabled.
Feb 17 14:11:07 noone kernel: SBF: Setting boot flags 0x1
Feb 17 14:11:07 noone kernel: Machine check exception polling timer started.
Feb 17 14:11:07 noone kernel: Installing knfsd (copyright (C) 1996 okir@monad.swb.de).
Feb 17 14:11:07 noone kernel: NTFS driver 2.1.6 [Flags: R/W DEBUG].
Feb 17 14:11:07 noone kernel: udf: registering filesystem
Feb 17 14:11:07 noone kernel: Initializing Cryptographic API
Feb 17 14:11:07 noone kernel: ACPI: AC Adapter [ADP1] (on-line)
Feb 17 14:11:07 noone kernel: ACPI: Battery Slot [BAT1] (battery present)
Feb 17 14:11:07 noone kernel: ACPI: Power Button (FF) [PWRF]
Feb 17 14:11:07 noone kernel: ACPI: Lid Switch [LID]
Feb 17 14:11:07 noone kernel: ACPI: Fan [FAN0] (off)
Feb 17 14:11:07 noone kernel: ACPI: Fan [FAN1] (off)
Feb 17 14:11:07 noone kernel: ACPI: Processor [CPU0] (supports C1 C2 C3)
Feb 17 14:11:07 noone kernel: ACPI: Thermal Zone [THRM] (62 C)
Feb 17 14:11:07 noone kernel: toshiba_acpi: Toshiba Laptop ACPI Extras version 0.17
Feb 17 14:11:07 noone kernel: toshiba_acpi:     HCI method: \_SB_.VALD.GHCI
Feb 17 14:11:07 noone kernel: isapnp: Scanning for PnP cards...
Feb 17 14:11:07 noone kernel: isapnp: No Plug & Play device found
Feb 17 14:11:07 noone kernel: pty: 2048 Unix98 ptys configured
Feb 17 14:11:07 noone kernel: Linux agpgart interface v0.100 (c) Dave Jones
Feb 17 14:11:07 noone kernel: agpgart: Detected an Intel i845 Chipset.
Feb 17 14:11:07 noone kernel: agpgart: Maximum main memory to use for agp memory: 690M
Feb 17 14:11:07 noone kernel: agpgart: AGP aperture is 256M @ 0xe0000000
Feb 17 14:11:07 noone kernel: loop: loaded (max 8 devices)
Feb 17 14:11:07 noone kernel: Using anticipatory io scheduler
Feb 17 14:11:07 noone kernel: nbd: registered device at major 43
Feb 17 14:11:08 noone kernel: Uniform Multi-Platform E-IDE driver Revision: 7.00alpha2
Feb 17 14:11:08 noone kernel: ide: Assuming 33MHz system bus speed for PIO modes; override with idebus=xx
Feb 17 14:11:08 noone kernel: ICH3M: IDE controller at PCI slot 0000:00:1f.1
Feb 17 14:11:08 noone kernel: ICH3M: chipset revision 2
Feb 17 14:11:08 noone kernel: ICH3M: not 100%% native mode: will probe irqs later
Feb 17 14:11:08 noone kernel:     ide0: BM-DMA at 0xcfa0-0xcfa7, BIOS settings: hda:DMA, hdb:pio
Feb 17 14:11:08 noone kernel:     ide1: BM-DMA at 0xcfa8-0xcfaf, BIOS settings: hdc:DMA, hdd:pio
Feb 17 14:11:08 noone kernel: hda: TOSHIBA MK6021GAS, ATA DISK drive
Feb 17 14:11:08 noone kernel: ide0 at 0x1f0-0x1f7,0x3f6 on irq 14
Feb 17 14:11:08 noone kernel: hdc: UJDA730 DVD/CDRW, ATAPI CD/DVD-ROM drive
Feb 17 14:11:08 noone kernel: ide1 at 0x170-0x177,0x376 on irq 15
Feb 17 14:11:08 noone kernel: hda: max request size: 128KiB
Feb 17 14:11:08 noone kernel: hda: 117210240 sectors (60011 MB), CHS=65535/16/63, UDMA(100)
Feb 17 14:11:08 noone kernel:  hda: hda1 hda2 hda3 hda4 < hda5 hda6 hda7 >
Feb 17 14:11:08 noone kernel: drivers/usb/host/uhci-hcd.c: USB Universal Host Controller Interface driver v2.1
Feb 17 14:11:08 noone kernel: uhci_hcd 0000:00:1d.0: UHCI Host Controller
Feb 17 14:11:08 noone kernel: uhci_hcd 0000:00:1d.0: irq 11, io base 0000efe0
Feb 17 14:11:08 noone kernel: uhci_hcd 0000:00:1d.0: new USB bus registered, assigned bus number 1
Feb 17 14:11:08 noone kernel: hub 1-0:1.0: USB hub found
Feb 17 14:11:08 noone kernel: hub 1-0:1.0: 2 ports detected
Feb 17 14:11:08 noone kernel: uhci_hcd 0000:00:1d.1: UHCI Host Controller
Feb 17 14:11:08 noone kernel: uhci_hcd 0000:00:1d.1: irq 7, io base 0000ef80
Feb 17 14:11:08 noone kernel: uhci_hcd 0000:00:1d.1: new USB bus registered, assigned bus number 2
Feb 17 14:11:08 noone kernel: hub 2-0:1.0: USB hub found
Feb 17 14:11:08 noone kernel: hub 2-0:1.0: 2 ports detected
Feb 17 14:11:08 noone kernel: PCI: Enabling device 0000:00:1d.2 (0000 -> 0001)
Feb 17 14:11:08 noone kernel: uhci_hcd 0000:00:1d.2: UHCI Host Controller
Feb 17 14:11:08 noone kernel: uhci_hcd 0000:00:1d.2: irq 6, io base 00001000
Feb 17 14:11:08 noone kernel: uhci_hcd 0000:00:1d.2: new USB bus registered, assigned bus number 3
Feb 17 14:11:08 noone kernel: hub 3-0:1.0: USB hub found
Feb 17 14:11:08 noone kernel: hub 3-0:1.0: 2 ports detected
Feb 17 14:11:08 noone kernel: mice: PS/2 mouse device common for all mice
Feb 17 14:11:08 noone kernel: serio: i8042 AUX port at 0x60,0x64 irq 12
Feb 17 14:11:08 noone kernel: serio: i8042 KBD port at 0x60,0x64 irq 1
Feb 17 14:11:08 noone kernel: input: AT Translated Set 2 keyboard on isa0060/serio0
Feb 17 14:11:08 noone kernel: EISA: Probing bus 0 at eisa0
Feb 17 14:11:08 noone kernel: oprofile: using NMI timer interrupt.
Feb 17 14:11:08 noone kernel: NET: Registered protocol family 2
Feb 17 14:11:08 noone kernel: IP: routing cache hash table of 8192 buckets, 64Kbytes
Feb 17 14:11:08 noone kernel: TCP: Hash tables configured (established 262144 bind 65536)
Feb 17 14:11:08 noone kernel: NET: Registered protocol family 1
Feb 17 14:11:08 noone kernel: NET: Registered protocol family 17
Feb 17 14:11:08 noone kernel: ACPI: (supports S0 S3 S4 S5)
Feb 17 14:11:08 noone kernel: kjournald starting.  Commit interval 5 seconds
Feb 17 14:11:08 noone kernel: EXT3-fs: mounted filesystem with ordered data mode.
Feb 17 14:11:08 noone kernel: VFS: Mounted root (ext3 filesystem) readonly.
Feb 17 14:11:08 noone kernel: Freeing unused kernel memory: 240k freed
Feb 17 14:11:08 noone kernel: usb 2-2: new full speed USB device using address 2
Feb 17 14:11:08 noone kernel: drivers/usb/core/usb.c: registered new driver hiddev
Feb 17 14:11:08 noone kernel: input: USB HID v1.00 Mouse [Synaptics Inc. Synaptics cPad] on usb-0000:00:1d.1-2
Feb 17 14:11:08 noone kernel: drivers/usb/core/usb.c: registered new driver hid
Feb 17 14:11:08 noone kernel: drivers/usb/input/hid-core.c: v2.0:USB HID core driver
Feb 17 14:11:08 noone kernel: atkbd.c: Unknown key released (translated set 2, code 0x7a on isa0060/serio0).
Feb 17 14:11:08 noone kernel: atkbd.c: This is an XFree86 bug. It shouldn't access hardware directly.
Feb 17 14:11:08 noone kernel: atkbd.c: Unknown key released (translated set 2, code 0x7a on isa0060/serio0).
Feb 17 14:11:08 noone pcmcia:  cardmgr.
Feb 17 14:11:08 noone kernel: atkbd.c: This is an XFree86 bug. It shouldn't access hardware directly.
Feb 17 14:11:08 noone cardmgr[1517]: starting, version is 3.1.31
Feb 17 14:11:08 noone rc: Starting pcmcia:  succeeded
Feb 17 14:11:08 noone kernel: Real Time Clock Driver v1.12
Feb 17 14:11:08 noone cardmgr[1517]: watching 3 sockets
Feb 17 14:11:08 noone kernel: EXT3 FS on hda5, internal journal
Feb 17 14:11:08 noone cardmgr[1517]: Card Services release does not match
Feb 17 14:11:08 noone kernel: Adding 1028152k swap on /dev/hda3.  Priority:-1 extents:1
Feb 17 14:11:08 noone cardmgr[1517]: socket 0: Intersil PRISM2 11 Mbps Wireless Adapter
Feb 17 14:11:08 noone kernel: kjournald starting.  Commit interval 5 seconds
Feb 17 14:11:08 noone kernel: EXT3 FS on hda2, internal journal
Feb 17 14:11:08 noone kernel: EXT3-fs: mounted filesystem with ordered data mode.
Feb 17 14:11:08 noone kernel: kjournald starting.  Commit interval 5 seconds
Feb 17 14:11:08 noone kernel: EXT3 FS on hda6, internal journal
Feb 17 14:11:08 noone kernel: EXT3-fs: mounted filesystem with ordered data mode.
Feb 17 14:11:08 noone kernel: NTFS volume version 3.1.
Feb 17 14:11:08 noone kernel: SCSI subsystem initialized
Feb 17 14:11:08 noone kernel: ide-scsi is deprecated for cd burning! Use ide-cd and give dev=/dev/hdX as device
Feb 17 14:11:08 noone kernel: scsi0 : SCSI host adapter emulation for IDE ATAPI devices
Feb 17 14:11:08 noone kernel:   Vendor: MATSHITA  Model: UJDA730 DVD/CDRW  Rev: 1.00
Feb 17 14:11:08 noone kernel:   Type:   CD-ROM                             ANSI SCSI revision: 02
Feb 17 14:11:08 noone kernel: sr0: scsi3-mmc drive: 24x/24x writer cd/rw xa/form2 cdda tray
Feb 17 14:11:08 noone kernel: Uniform CD-ROM driver Revision: 3.20
Feb 17 14:11:08 noone kernel: IA-32 Microcode Update Driver: v1.13 <tigran@veritas.com>
Feb 17 14:11:08 noone cardmgr[1517]: executing: 'modprobe hermes'
Feb 17 14:11:08 noone kernel: microcode: error! Bad data in microcode data file
Feb 17 14:11:08 noone cardmgr[1517]: executing: 'modprobe orinoco'
Feb 17 14:11:08 noone kernel: microcode: Error in the microcode data
Feb 17 14:11:09 noone cardmgr[1517]: executing: 'modprobe orinoco_cs'
Feb 17 14:11:09 noone kernel: ip_tables: (C) 2000-2002 Netfilter core team
Feb 17 14:11:09 noone cardmgr[1517]: executing: './network start eth1'
Feb 17 14:11:09 noone kernel: Intel(R) PRO/100 Network Driver - version 2.3.36-k1
Feb 17 14:11:09 noone kernel: Copyright (c) 2003 Intel Corporation
Feb 17 14:11:09 noone kernel: 
Feb 17 14:11:09 noone kernel: e100: eth0: Intel(R) PRO/100 Network Connection
Feb 17 14:11:09 noone kernel:   Hardware receive checksums enabled
Feb 17 14:11:09 noone kernel: 
Feb 17 14:11:09 noone kernel: ip_tables: (C) 2000-2002 Netfilter core team
Feb 17 14:11:09 noone kernel: e100: eth0 NIC Link is Up 10 Mbps Half duplex
Feb 17 14:11:09 noone kernel: Linux Kernel Card Services
Feb 17 14:11:09 noone kernel:   options:  [pci] [cardbus] [pm]
Feb 17 14:11:09 noone kernel: PCI: Enabling device 0000:02:0a.0 (0000 -> 0002)
Feb 17 14:11:09 noone kernel: Yenta: CardBus bridge found at 0000:02:0a.0 [12a3:ab01]
Feb 17 14:11:09 noone kernel: Yenta: Using CSCINT to route CSC interrupts to PCI
Feb 17 14:11:09 noone kernel: Yenta: Routing CardBus interrupts to PCI
Feb 17 14:11:09 noone kernel: Yenta: ISA IRQ mask 0x0000, PCI irq 10
Feb 17 14:11:09 noone kernel: Socket status: 30000010
Feb 17 14:11:09 noone kernel: PCI: Enabling device 0000:02:0b.0 (0000 -> 0002)
Feb 17 14:11:09 noone kernel: Yenta: CardBus bridge found at 0000:02:0b.0 [1179:0001]
Feb 17 14:11:09 noone kernel: Yenta: ISA IRQ mask 0x0008, PCI irq 11
Feb 17 14:11:09 noone kernel: Socket status: 30000007
Feb 17 14:11:09 noone kernel: PCI: Enabling device 0000:02:0b.1 (0000 -> 0002)
Feb 17 14:11:09 noone kernel: Yenta: CardBus bridge found at 0000:02:0b.1 [1179:0001]
Feb 17 14:11:09 noone kernel: Yenta: ISA IRQ mask 0x0008, PCI irq 10
Feb 17 14:11:09 noone kernel: Socket status: 30000007
Feb 17 14:11:09 noone kernel: cs: IO port probe 0x0c00-0x0cff: clean.
Feb 17 14:11:09 noone kernel: cs: IO port probe 0x0100-0x04ff: excluding 0x1e0-0x1e7 0x3c0-0x3df 0x4d0-0x4d7
Feb 17 14:11:09 noone kernel: cs: IO port probe 0x0a00-0x0aff: clean.
Feb 17 14:11:09 noone kernel: cs: memory probe 0xa0000000-0xa0ffffff: clean.
Feb 17 14:11:11 noone kernel: UDF-fs: No VRS found
Feb 17 14:11:13 noone netfs: Mounting other filesystems:  succeeded
Feb 17 14:11:14 noone autofs: automount startup succeeded
Feb 17 14:11:14 noone smartd[1598]: smartd version 5.21 Copyright (C) 2002-3 Bruce Allen 
Feb 17 14:11:14 noone smartd[1598]: Home page is http://smartmontools.sourceforge.net/  
Feb 17 14:11:14 noone smartd[1598]: Opened configuration file /etc/smartd.conf 
Feb 17 14:11:14 noone smartd[1598]: Configuration file /etc/smartd.conf parsed. 
Feb 17 14:11:14 noone smartd[1598]: Device: /dev/hda, opened 
Feb 17 14:11:14 noone smartd[1598]: Device: /dev/hda, found in smartd database. 
Feb 17 14:11:14 noone smartd[1598]: Device: /dev/hda, is SMART capable. Adding to "monitor" list. 
Feb 17 14:11:14 noone smartd[1598]: Monitoring 1 ATA and 0 SCSI devices 
Feb 17 14:11:14 noone smartd[1600]: smartd has fork()ed into background mode. New PID=1600. 
Feb 17 14:11:14 noone smartd: smartd startup succeeded
Feb 17 14:11:14 noone acpid: acpid startup succeeded
Feb 17 14:11:14 noone irda: irattach startup succeeded
Feb 17 14:11:14 noone irattach: Failed to open /dev/ttyS2: No such device
Feb 17 14:11:14 noone irattach: Stopping device /dev/ttyS2
Feb 17 14:11:15 noone kernel: NET: Registered protocol family 23
Feb 17 14:11:15 noone irattach: ioctl(SIOCGIFFLAGS): No such device
Feb 17 14:11:15 noone irattach: exiting ... 
Feb 17 14:11:18 noone kernel: lp: driver loaded but no devices found
Feb 17 14:11:20 noone cups: cupsd startup succeeded
Feb 17 14:11:21 noone sshd:  succeeded
Feb 17 14:11:21 noone xinetd: xinetd startup succeeded
Feb 17 14:11:22 noone xinetd[1880]: xinetd Version 2.3.12 started with libwrap loadavg options compiled in.
Feb 17 14:11:22 noone xinetd[1880]: Started working: 0 available services
Feb 17 14:11:25 noone spamassassin: spamd startup succeeded
Feb 17 14:11:26 noone gpm: gpm startup succeeded
Feb 17 14:11:26 noone crond: crond startup succeeded
Feb 17 14:11:27 noone xfs: xfs startup succeeded
Feb 17 14:11:28 noone xfs: ignoring font path element /usr/X11R6/lib/X11/fonts/cyrillic (unreadable) 
Feb 17 14:11:28 noone anacron: anacron startup succeeded
Feb 17 14:11:30 noone atd: atd startup succeeded
Feb 17 14:11:31 noone messagebus: messagebus startup succeeded
Feb 17 14:11:31 noone ieee1394: Starting FireWire...
Feb 17 14:11:31 noone ieee1394: FATAL: Module scsi_mod already in kernel.
Feb 17 14:11:31 noone kernel: ohci1394: $Rev: 1097 $ Ben Collins <bcollins@debian.org>
Feb 17 14:11:31 noone kernel: PCI: Enabling device 0000:02:07.0 (0000 -> 0002)
Feb 17 14:11:32 noone kernel: ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
Feb 17 14:11:32 noone kernel: ohci1394: fw-host0: Runaway loop while stopping context: ...
Feb 17 14:11:32 noone last message repeated 3 times
Feb 17 14:11:32 noone kernel: ohci1394: fw-host0: OHCI-1394 165.165 (PCI): IRQ=[11]  MMIO=[30000800-30000fff]  Max Packet=[65536]
Feb 17 14:11:32 noone kernel: ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
Feb 17 14:11:32 noone kernel: sbp2: $Rev: 1096 $ Ben Collins <bcollins@debian.org>
Feb 17 14:11:32 noone kernel: raw1394: /dev/raw1394 device initialized
Feb 17 14:11:32 noone ieee1394: ...you can use the device(s) now
Feb 17 14:11:32 noone rc: Starting ieee1394:  succeeded
Feb 17 14:11:34 noone kernel: atkbd.c: Unknown key released (translated set 2, code 0x7a on isa0060/serio0).
Feb 17 14:11:34 noone kernel: atkbd.c: This is an XFree86 bug. It shouldn't access hardware directly.
Feb 17 14:11:34 noone kernel: atkbd.c: Unknown key released (translated set 2, code 0x7a on isa0060/serio0).
Feb 17 14:11:34 noone kernel: atkbd.c: This is an XFree86 bug. It shouldn't access hardware directly.
Feb 17 14:20:01 noone kernel: PCI: Enabling device 0000:00:1f.5 (0000 -> 0001)
Feb 17 14:20:01 noone kernel: MC'97 1 converters and GPIO not ready (0xf200)
Feb 17 14:20:01 noone kernel: intel8x0_measure_ac97_clock: measured 49315 usecs
Feb 17 14:20:01 noone kernel: intel8x0: clocking to 48000
::::::::::::::
messages-263rc4-sbp2_1130.txt
::::::::::::::
Feb 17 16:04:59 noone syslogd 1.4.1: restart.
Feb 17 16:04:59 noone syslog: syslogd startup succeeded
Feb 17 16:04:59 noone syslog: klogd startup succeeded
Feb 17 16:04:59 noone kernel: klogd 1.4.1, log source = /proc/kmsg started.
Feb 17 16:04:59 noone kernel: Linux version 2.6.3-rc4 (root@noone.notme.org) (gcc version 3.3.2 20031022 (Red Hat Linux 3.3.2-1)) #1 Tue Feb 17 15:48:48 CST 2004
Feb 17 16:04:59 noone kernel: BIOS-provided physical RAM map:
Feb 17 16:04:59 noone kernel:  BIOS-e820: 0000000000000000 - 000000000009fc00 (usable)
Feb 17 16:04:59 noone kernel:  BIOS-e820: 000000000009fc00 - 00000000000a0000 (reserved)
Feb 17 16:04:59 noone kernel:  BIOS-e820: 00000000000e0000 - 00000000000eee00 (reserved)
Feb 17 16:04:59 noone kernel:  BIOS-e820: 00000000000eee00 - 00000000000ef000 (ACPI NVS)
Feb 17 16:04:59 noone kernel:  BIOS-e820: 00000000000ef000 - 0000000000100000 (reserved)
Feb 17 16:04:59 noone kernel:  BIOS-e820: 0000000000100000 - 000000002ffd0000 (usable)
Feb 17 16:04:59 noone kernel:  BIOS-e820: 000000002ffd0000 - 000000002ffe0000 (ACPI data)
Feb 17 16:04:59 noone kernel:  BIOS-e820: 000000002ffe0000 - 0000000030000000 (reserved)
Feb 17 16:04:59 noone irqbalance: irqbalance startup succeeded
Feb 17 16:04:59 noone kernel:  BIOS-e820: 00000000feda0000 - 00000000fedc0000 (reserved)
Feb 17 16:04:59 noone kernel:  BIOS-e820: 00000000ffb80000 - 00000000ffc00000 (reserved)
Feb 17 16:04:59 noone kernel:  BIOS-e820: 00000000fff80000 - 0000000100000000 (reserved)
Feb 17 16:04:59 noone portmap: portmap startup succeeded
Feb 17 16:04:59 noone kernel: 767MB LOWMEM available.
Feb 17 16:04:59 noone kernel: On node 0 totalpages: 196560
Feb 17 16:04:59 noone kernel:   DMA zone: 4096 pages, LIFO batch:1
Feb 17 16:04:59 noone kernel:   Normal zone: 192464 pages, LIFO batch:16
Feb 17 16:04:59 noone kernel:   HighMem zone: 0 pages, LIFO batch:1
Feb 17 16:04:59 noone kernel: DMI 2.3 present.
Feb 17 16:04:59 noone random: Initializing random number generator:  succeeded
Feb 17 16:04:59 noone kernel: ACPI: RSDP (v000 TOSHIB                                    ) @ 0x000f0180
Feb 17 16:05:00 noone kernel: ACPI: RSDT (v001 TOSHIB 5100     0x20020408 TASM 0x04010000) @ 0x2ffd0000
Feb 17 16:05:00 noone kernel: ACPI: FADT (v002 TOSHIB 5100     0x20020408 TASM 0x04010000) @ 0x2ffd0058
Feb 17 16:05:00 noone kernel: ACPI: DBGP (v001 TOSHIB 5100     0x20020408 TASM 0x04010000) @ 0x2ffd00dc
Feb 17 16:05:00 noone kernel: ACPI: BOOT (v001 TOSHIB 5100     0x20020408 TASM 0x04010000) @ 0x2ffd0030
Feb 17 16:05:00 noone pcmcia: Starting PCMCIA services:
Feb 17 16:05:00 noone kernel: ACPI: DSDT (v001 TOSHIB 5100     0x20020408 MSFT 0x0100000a) @ 0x00000000
Feb 17 16:05:00 noone kernel: Built 1 zonelists
Feb 17 16:05:00 noone kernel: Kernel command line: ro root=/dev/hda5 hdc=ide-scsi rhgb vga=0x31c
Feb 17 16:05:00 noone kernel: ide_setup: hdc=ide-scsi
Feb 17 16:05:00 noone kernel: No local APIC present or hardware disabled
Feb 17 16:05:00 noone kernel: Initializing CPU#0
Feb 17 16:05:00 noone kernel: PID hash table entries: 4096 (order 12: 32768 bytes)
Feb 17 16:05:00 noone kernel: Detected 1794.380 MHz processor.
Feb 17 16:05:00 noone kernel: Using tsc for high-res timesource
Feb 17 16:05:00 noone kernel: Console: colour VGA+ 80x60
Feb 17 16:05:00 noone kernel: Memory: 773808k/786240k available (2410k kernel code, 11688k reserved, 952k data, 240k init, 0k highmem)
Feb 17 16:05:00 noone kernel: Checking if this processor honours the WP bit even in supervisor mode... Ok.
Feb 17 16:05:00 noone kernel: Calibrating delay loop... 3547.13 BogoMIPS
Feb 17 16:05:00 noone kernel: Dentry cache hash table entries: 131072 (order: 7, 524288 bytes)
Feb 17 16:05:00 noone kernel: Inode-cache hash table entries: 65536 (order: 6, 262144 bytes)
Feb 17 16:05:00 noone kernel: Mount-cache hash table entries: 512 (order: 0, 4096 bytes)
Feb 17 16:05:00 noone kernel: CPU: Trace cache: 12K uops, L1 D cache: 8K
Feb 17 16:05:00 noone kernel: CPU: L2 cache: 512K
Feb 17 16:05:00 noone kernel: Intel machine check architecture supported.
Feb 17 16:05:00 noone kernel: Intel machine check reporting enabled on CPU#0.
Feb 17 16:05:00 noone kernel: CPU#0: Intel P4/Xeon Extended MCE MSRs (12) available
Feb 17 16:05:00 noone kernel: CPU#0: Thermal monitoring enabled
Feb 17 16:05:00 noone kernel: CPU: Intel(R) Pentium(R) 4 Mobile CPU 1.80GHz stepping 04
Feb 17 16:05:00 noone kernel: Enabling fast FPU save and restore... done.
Feb 17 16:05:00 noone kernel: Enabling unmasked SIMD FPU exception support... done.
Feb 17 16:05:00 noone kernel: Checking 'hlt' instruction... OK.
Feb 17 16:05:00 noone kernel: POSIX conformance testing by UNIFIX
Feb 17 16:05:00 noone kernel: NET: Registered protocol family 16
Feb 17 16:05:00 noone kernel: EISA bus registered
Feb 17 16:05:00 noone kernel: PCI: PCI BIOS revision 2.10 entry at 0xfcd8a, last bus=5
Feb 17 16:05:00 noone kernel: PCI: Using configuration type 1
Feb 17 16:05:00 noone kernel: mtrr: v2.0 (20020519)
Feb 17 16:05:00 noone kernel: ACPI: Subsystem revision 20040116
Feb 17 16:05:00 noone kernel: ACPI: IRQ9 SCI: Level Trigger.
Feb 17 16:05:00 noone kernel: ACPI: Interpreter enabled
Feb 17 16:05:00 noone kernel: ACPI: Using PIC for interrupt routing
Feb 17 16:05:00 noone kernel: ACPI: PCI Interrupt Link [LNKA] (IRQs 3 4 6 7 10 *11 12)
Feb 17 16:05:00 noone kernel: ACPI: PCI Interrupt Link [LNKB] (IRQs 3 4 6 7 10 11 12)
Feb 17 16:05:00 noone kernel: ACPI: PCI Interrupt Link [LNKC] (IRQs 3 4 *6 7 10 11 12)
Feb 17 16:05:00 noone kernel: ACPI: PCI Interrupt Link [LNKD] (IRQs 3 4 6 *7 10 11 12)
Feb 17 16:05:00 noone kernel: ACPI: PCI Interrupt Link [LNKE] (IRQs 3 *4 6 7 10 11 12)
Feb 17 16:05:00 noone kernel: ACPI: PCI Interrupt Link [LNKF] (IRQs 3 4 6 7 10 11 12)
Feb 17 16:05:00 noone kernel: ACPI: PCI Interrupt Link [LNKG] (IRQs *5)
Feb 17 16:05:00 noone kernel: ACPI: PCI Interrupt Link [LNKH] (IRQs 3 4 6 7 10 11 12)
Feb 17 16:05:00 noone kernel: ACPI: PCI Root Bridge [PCI0] (00:00)
Feb 17 16:05:00 noone kernel: PCI: Probing PCI hardware (bus 00)
Feb 17 16:05:00 noone kernel: Transparent bridge - 0000:00:1e.0
Feb 17 16:05:00 noone kernel: ACPI: Power Resource [PFN0] (off)
Feb 17 16:05:00 noone kernel: ACPI: Power Resource [PFN1] (off)
Feb 17 16:05:00 noone kernel: Linux Plug and Play Support v0.97 (c) Adam Belay
Feb 17 16:05:00 noone kernel: Toshiba System Managment Mode driver v1.11 26/9/2001
Feb 17 16:05:00 noone kernel: drivers/usb/core/usb.c: registered new driver usbfs
Feb 17 16:05:00 noone kernel: drivers/usb/core/usb.c: registered new driver hub
Feb 17 16:05:00 noone kernel: ACPI: PCI Interrupt Link [LNKA] enabled at IRQ 11
Feb 17 16:05:00 noone kernel: ACPI: PCI Interrupt Link [LNKD] enabled at IRQ 7
Feb 17 16:05:00 noone kernel: ACPI: PCI Interrupt Link [LNKC] enabled at IRQ 6
Feb 17 16:05:00 noone kernel: ACPI: PCI Interrupt Link [LNKB] enabled at IRQ 10
Feb 17 16:05:00 noone kernel: ACPI: PCI Interrupt Link [LNKG] enabled at IRQ 5
Feb 17 16:05:00 noone kernel: ACPI: PCI Interrupt Link [LNKF] enabled at IRQ 11
Feb 17 16:05:00 noone kernel: ACPI: PCI Interrupt Link [LNKE] enabled at IRQ 4
Feb 17 16:05:00 noone kernel: ACPI: PCI Interrupt Link [LNKH] enabled at IRQ 10
Feb 17 16:05:00 noone kernel: PCI: Using ACPI for IRQ routing
Feb 17 16:05:00 noone kernel: PCI: if you experience problems, try using option 'pci=noacpi' or even 'acpi=off'
Feb 17 16:05:00 noone kernel: SBF: Simple Boot Flag extension found and enabled.
Feb 17 16:05:00 noone kernel: SBF: Setting boot flags 0x1
Feb 17 16:05:00 noone kernel: Machine check exception polling timer started.
Feb 17 16:05:00 noone kernel: Installing knfsd (copyright (C) 1996 okir@monad.swb.de).
Feb 17 16:05:00 noone kernel: NTFS driver 2.1.6 [Flags: R/W DEBUG].
Feb 17 16:05:00 noone kernel: udf: registering filesystem
Feb 17 16:05:00 noone kernel: Initializing Cryptographic API
Feb 17 16:05:00 noone kernel: ACPI: AC Adapter [ADP1] (on-line)
Feb 17 16:05:00 noone kernel: ACPI: Battery Slot [BAT1] (battery present)
Feb 17 16:05:00 noone kernel: ACPI: Power Button (FF) [PWRF]
Feb 17 16:05:00 noone kernel: ACPI: Lid Switch [LID]
Feb 17 16:05:00 noone kernel: ACPI: Fan [FAN0] (off)
Feb 17 16:05:00 noone kernel: ACPI: Fan [FAN1] (off)
Feb 17 16:05:00 noone kernel: ACPI: Processor [CPU0] (supports C1 C2 C3)
Feb 17 16:05:00 noone kernel: ACPI: Thermal Zone [THRM] (70 C)
Feb 17 16:05:00 noone kernel: toshiba_acpi: Toshiba Laptop ACPI Extras version 0.17
Feb 17 16:05:00 noone kernel: toshiba_acpi:     HCI method: \_SB_.VALD.GHCI
Feb 17 16:05:00 noone kernel: isapnp: Scanning for PnP cards...
Feb 17 16:05:00 noone kernel: isapnp: No Plug & Play device found
Feb 17 16:05:00 noone kernel: pty: 2048 Unix98 ptys configured
Feb 17 16:05:00 noone kernel: Linux agpgart interface v0.100 (c) Dave Jones
Feb 17 16:05:00 noone kernel: agpgart: Detected an Intel i845 Chipset.
Feb 17 16:05:00 noone kernel: agpgart: Maximum main memory to use for agp memory: 690M
Feb 17 16:05:01 noone kernel: agpgart: AGP aperture is 256M @ 0xe0000000
Feb 17 16:05:01 noone kernel: loop: loaded (max 8 devices)
Feb 17 16:05:01 noone kernel: Using anticipatory io scheduler
Feb 17 16:05:01 noone kernel: nbd: registered device at major 43
Feb 17 16:05:01 noone kernel: Uniform Multi-Platform E-IDE driver Revision: 7.00alpha2
Feb 17 16:05:01 noone kernel: ide: Assuming 33MHz system bus speed for PIO modes; override with idebus=xx
Feb 17 16:05:01 noone kernel: ICH3M: IDE controller at PCI slot 0000:00:1f.1
Feb 17 16:05:01 noone kernel: ICH3M: chipset revision 2
Feb 17 16:05:01 noone kernel: ICH3M: not 100%% native mode: will probe irqs later
Feb 17 16:05:01 noone kernel:     ide0: BM-DMA at 0xcfa0-0xcfa7, BIOS settings: hda:DMA, hdb:pio
Feb 17 16:05:01 noone kernel:     ide1: BM-DMA at 0xcfa8-0xcfaf, BIOS settings: hdc:DMA, hdd:pio
Feb 17 16:05:01 noone kernel: hda: TOSHIBA MK6021GAS, ATA DISK drive
Feb 17 16:05:01 noone kernel: ide0 at 0x1f0-0x1f7,0x3f6 on irq 14
Feb 17 16:05:01 noone kernel: hdc: UJDA730 DVD/CDRW, ATAPI CD/DVD-ROM drive
Feb 17 16:05:01 noone kernel: ide1 at 0x170-0x177,0x376 on irq 15
Feb 17 16:05:01 noone kernel: hda: max request size: 128KiB
Feb 17 16:05:01 noone kernel: hda: 117210240 sectors (60011 MB), CHS=65535/16/63, UDMA(100)
Feb 17 16:05:01 noone kernel:  hda: hda1 hda2 hda3 hda4 < hda5 hda6 hda7 >
Feb 17 16:05:01 noone kernel: drivers/usb/host/uhci-hcd.c: USB Universal Host Controller Interface driver v2.1
Feb 17 16:05:01 noone kernel: uhci_hcd 0000:00:1d.0: UHCI Host Controller
Feb 17 16:05:01 noone kernel: uhci_hcd 0000:00:1d.0: irq 11, io base 0000efe0
Feb 17 16:05:01 noone kernel: uhci_hcd 0000:00:1d.0: new USB bus registered, assigned bus number 1
Feb 17 16:05:01 noone kernel: hub 1-0:1.0: USB hub found
Feb 17 16:05:01 noone kernel: hub 1-0:1.0: 2 ports detected
Feb 17 16:05:01 noone kernel: uhci_hcd 0000:00:1d.1: UHCI Host Controller
Feb 17 16:05:01 noone kernel: uhci_hcd 0000:00:1d.1: irq 7, io base 0000ef80
Feb 17 16:05:01 noone kernel: uhci_hcd 0000:00:1d.1: new USB bus registered, assigned bus number 2
Feb 17 16:05:01 noone kernel: hub 2-0:1.0: USB hub found
Feb 17 16:05:01 noone kernel: hub 2-0:1.0: 2 ports detected
Feb 17 16:05:01 noone kernel: PCI: Enabling device 0000:00:1d.2 (0000 -> 0001)
Feb 17 16:05:01 noone kernel: uhci_hcd 0000:00:1d.2: UHCI Host Controller
Feb 17 16:05:01 noone kernel: uhci_hcd 0000:00:1d.2: irq 6, io base 00001000
Feb 17 16:05:01 noone kernel: uhci_hcd 0000:00:1d.2: new USB bus registered, assigned bus number 3
Feb 17 16:05:01 noone kernel: hub 3-0:1.0: USB hub found
Feb 17 16:05:01 noone kernel: hub 3-0:1.0: 2 ports detected
Feb 17 16:05:01 noone kernel: mice: PS/2 mouse device common for all mice
Feb 17 16:05:01 noone kernel: serio: i8042 AUX port at 0x60,0x64 irq 12
Feb 17 16:05:01 noone kernel: serio: i8042 KBD port at 0x60,0x64 irq 1
Feb 17 16:05:01 noone kernel: input: AT Translated Set 2 keyboard on isa0060/serio0
Feb 17 16:05:01 noone kernel: EISA: Probing bus 0 at eisa0
Feb 17 16:05:01 noone kernel: oprofile: using NMI timer interrupt.
Feb 17 16:05:01 noone kernel: NET: Registered protocol family 2
Feb 17 16:05:01 noone kernel: IP: routing cache hash table of 8192 buckets, 64Kbytes
Feb 17 16:05:01 noone kernel: TCP: Hash tables configured (established 262144 bind 65536)
Feb 17 16:05:01 noone kernel: NET: Registered protocol family 1
Feb 17 16:05:01 noone kernel: NET: Registered protocol family 17
Feb 17 16:05:01 noone kernel: ACPI: (supports S0 S3 S4 S5)
Feb 17 16:05:01 noone kernel: kjournald starting.  Commit interval 5 seconds
Feb 17 16:05:01 noone kernel: EXT3-fs: mounted filesystem with ordered data mode.
Feb 17 16:05:01 noone kernel: VFS: Mounted root (ext3 filesystem) readonly.
Feb 17 16:05:01 noone kernel: Freeing unused kernel memory: 240k freed
Feb 17 16:05:01 noone kernel: usb 2-2: new full speed USB device using address 2
Feb 17 16:05:01 noone kernel: drivers/usb/core/usb.c: registered new driver hiddev
Feb 17 16:05:01 noone kernel: input: USB HID v1.00 Mouse [Synaptics Inc. Synaptics cPad] on usb-0000:00:1d.1-2
Feb 17 16:05:01 noone kernel: drivers/usb/core/usb.c: registered new driver hid
Feb 17 16:05:01 noone kernel: drivers/usb/input/hid-core.c: v2.0:USB HID core driver
Feb 17 16:05:01 noone kernel: atkbd.c: Unknown key released (translated set 2, code 0x7a on isa0060/serio0).
Feb 17 16:05:01 noone kernel: atkbd.c: This is an XFree86 bug. It shouldn't access hardware directly.
Feb 17 16:05:01 noone kernel: atkbd.c: Unknown key released (translated set 2, code 0x7a on isa0060/serio0).
Feb 17 16:05:01 noone kernel: atkbd.c: This is an XFree86 bug. It shouldn't access hardware directly.
Feb 17 16:05:01 noone kernel: Real Time Clock Driver v1.12
Feb 17 16:05:01 noone kernel: EXT3 FS on hda5, internal journal
Feb 17 16:05:01 noone kernel: Adding 1028152k swap on /dev/hda3.  Priority:-1 extents:1
Feb 17 16:05:01 noone kernel: kjournald starting.  Commit interval 5 seconds
Feb 17 16:05:01 noone kernel: EXT3 FS on hda2, internal journal
Feb 17 16:05:01 noone pcmcia:  cardmgr.
Feb 17 16:05:01 noone kernel: EXT3-fs: mounted filesystem with ordered data mode.
Feb 17 16:05:01 noone cardmgr[1517]: starting, version is 3.1.31
Feb 17 16:05:01 noone rc: Starting pcmcia:  succeeded
Feb 17 16:05:01 noone kernel: kjournald starting.  Commit interval 5 seconds
Feb 17 16:05:01 noone cardmgr[1517]: watching 3 sockets
Feb 17 16:05:01 noone kernel: EXT3 FS on hda6, internal journal
Feb 17 16:05:01 noone cardmgr[1517]: Card Services release does not match
Feb 17 16:05:01 noone kernel: EXT3-fs: mounted filesystem with ordered data mode.
Feb 17 16:05:01 noone cardmgr[1517]: socket 0: Intersil PRISM2 11 Mbps Wireless Adapter
Feb 17 16:05:01 noone kernel: NTFS volume version 3.1.
Feb 17 16:05:01 noone kernel: SCSI subsystem initialized
Feb 17 16:05:01 noone kernel: ide-scsi is deprecated for cd burning! Use ide-cd and give dev=/dev/hdX as device
Feb 17 16:05:01 noone kernel: scsi0 : SCSI host adapter emulation for IDE ATAPI devices
Feb 17 16:05:01 noone kernel:   Vendor: MATSHITA  Model: UJDA730 DVD/CDRW  Rev: 1.00
Feb 17 16:05:01 noone kernel:   Type:   CD-ROM                             ANSI SCSI revision: 02
Feb 17 16:05:01 noone kernel: sr0: scsi3-mmc drive: 24x/24x writer cd/rw xa/form2 cdda tray
Feb 17 16:05:01 noone kernel: Uniform CD-ROM driver Revision: 3.20
Feb 17 16:05:02 noone kernel: IA-32 Microcode Update Driver: v1.13 <tigran@veritas.com>
Feb 17 16:05:02 noone kernel: microcode: error! Bad data in microcode data file
Feb 17 16:05:02 noone kernel: microcode: Error in the microcode data
Feb 17 16:05:02 noone kernel: ip_tables: (C) 2000-2002 Netfilter core team
Feb 17 16:05:02 noone kernel: Intel(R) PRO/100 Network Driver - version 2.3.36-k1
Feb 17 16:05:02 noone kernel: Copyright (c) 2003 Intel Corporation
Feb 17 16:05:02 noone kernel: 
Feb 17 16:05:02 noone kernel: e100: eth0: Intel(R) PRO/100 Network Connection
Feb 17 16:05:02 noone cardmgr[1517]: executing: 'modprobe hermes'
Feb 17 16:05:02 noone kernel:   Hardware receive checksums enabled
Feb 17 16:05:02 noone cardmgr[1517]: executing: 'modprobe orinoco'
Feb 17 16:05:02 noone kernel: 
Feb 17 16:05:02 noone cardmgr[1517]: executing: 'modprobe orinoco_cs'
Feb 17 16:05:02 noone kernel: ip_tables: (C) 2000-2002 Netfilter core team
Feb 17 16:05:02 noone cardmgr[1517]: executing: './network start eth1'
Feb 17 16:05:02 noone kernel: e100: eth0 NIC Link is Up 10 Mbps Half duplex
Feb 17 16:05:02 noone kernel: Linux Kernel Card Services
Feb 17 16:05:02 noone kernel:   options:  [pci] [cardbus] [pm]
Feb 17 16:05:02 noone kernel: PCI: Enabling device 0000:02:0a.0 (0000 -> 0002)
Feb 17 16:05:02 noone kernel: Yenta: CardBus bridge found at 0000:02:0a.0 [12a3:ab01]
Feb 17 16:05:02 noone kernel: Yenta: Using CSCINT to route CSC interrupts to PCI
Feb 17 16:05:02 noone kernel: Yenta: Routing CardBus interrupts to PCI
Feb 17 16:05:02 noone kernel: Yenta: ISA IRQ mask 0x0000, PCI irq 10
Feb 17 16:05:02 noone kernel: Socket status: 30000010
Feb 17 16:05:02 noone kernel: PCI: Enabling device 0000:02:0b.0 (0000 -> 0002)
Feb 17 16:05:02 noone kernel: Yenta: CardBus bridge found at 0000:02:0b.0 [1179:0001]
Feb 17 16:05:02 noone kernel: Yenta: ISA IRQ mask 0x0008, PCI irq 11
Feb 17 16:05:02 noone kernel: Socket status: 30000007
Feb 17 16:05:02 noone kernel: PCI: Enabling device 0000:02:0b.1 (0000 -> 0002)
Feb 17 16:05:02 noone kernel: Yenta: CardBus bridge found at 0000:02:0b.1 [1179:0001]
Feb 17 16:05:02 noone kernel: Yenta: ISA IRQ mask 0x0008, PCI irq 10
Feb 17 16:05:02 noone kernel: Socket status: 30000007
Feb 17 16:05:02 noone kernel: cs: IO port probe 0x0c00-0x0cff: clean.
Feb 17 16:05:02 noone kernel: cs: IO port probe 0x0100-0x04ff: excluding 0x1e0-0x1e7 0x3c0-0x3df 0x4d0-0x4d7
Feb 17 16:05:02 noone kernel: cs: IO port probe 0x0a00-0x0aff: clean.
Feb 17 16:05:02 noone kernel: cs: memory probe 0xa0000000-0xa0ffffff: clean.
Feb 17 16:05:04 noone kernel: UDF-fs: No VRS found
Feb 17 16:05:06 noone netfs: Mounting other filesystems:  succeeded
Feb 17 16:05:07 noone autofs: automount startup succeeded
Feb 17 16:05:07 noone smartd[1598]: smartd version 5.21 Copyright (C) 2002-3 Bruce Allen 
Feb 17 16:05:07 noone smartd[1598]: Home page is http://smartmontools.sourceforge.net/  
Feb 17 16:05:07 noone smartd[1598]: Opened configuration file /etc/smartd.conf 
Feb 17 16:05:07 noone smartd[1598]: Configuration file /etc/smartd.conf parsed. 
Feb 17 16:05:07 noone smartd[1598]: Device: /dev/hda, opened 
Feb 17 16:05:07 noone smartd[1598]: Device: /dev/hda, found in smartd database. 
Feb 17 16:05:07 noone smartd[1598]: Device: /dev/hda, is SMART capable. Adding to "monitor" list. 
Feb 17 16:05:07 noone smartd[1598]: Monitoring 1 ATA and 0 SCSI devices 
Feb 17 16:05:07 noone smartd[1600]: smartd has fork()ed into background mode. New PID=1600. 
Feb 17 16:05:07 noone smartd: smartd startup succeeded
Feb 17 16:05:07 noone acpid: acpid startup succeeded
Feb 17 16:05:08 noone irda: irattach startup succeeded
Feb 17 16:05:08 noone irattach: Failed to open /dev/ttyS2: No such device
Feb 17 16:05:08 noone irattach: Stopping device /dev/ttyS2
Feb 17 16:05:08 noone kernel: NET: Registered protocol family 23
Feb 17 16:05:08 noone irattach: ioctl(SIOCGIFFLAGS): No such device
Feb 17 16:05:08 noone irattach: exiting ... 
Feb 17 16:05:11 noone kernel: lp: driver loaded but no devices found
Feb 17 16:05:14 noone cups: cupsd startup succeeded
Feb 17 16:05:14 noone sshd:  succeeded
Feb 17 16:05:14 noone xinetd: xinetd startup succeeded
Feb 17 16:05:15 noone xinetd[1880]: xinetd Version 2.3.12 started with libwrap loadavg options compiled in.
Feb 17 16:05:15 noone xinetd[1880]: Started working: 0 available services
Feb 17 16:05:18 noone spamassassin: spamd startup succeeded
Feb 17 16:05:19 noone gpm: gpm startup succeeded
Feb 17 16:05:19 noone crond: crond startup succeeded
Feb 17 16:05:21 noone xfs: xfs startup succeeded
Feb 17 16:05:21 noone anacron: anacron startup succeeded
Feb 17 16:05:21 noone atd: atd startup succeeded
Feb 17 16:05:21 noone xfs: ignoring font path element /usr/X11R6/lib/X11/fonts/cyrillic (unreadable) 
Feb 17 16:05:21 noone messagebus: messagebus startup succeeded
Feb 17 16:05:22 noone ieee1394: Starting FireWire...
Feb 17 16:05:22 noone ieee1394: FATAL: Module scsi_mod already in kernel.
Feb 17 16:05:22 noone kernel: ohci1394: $Rev: 1131 $ Ben Collins <bcollins@debian.org>
Feb 17 16:05:22 noone kernel: PCI: Enabling device 0000:02:07.0 (0000 -> 0002)
Feb 17 16:05:22 noone kernel: ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
Feb 17 16:05:22 noone kernel: ohci1394: fw-host0: Runaway loop while stopping context: ...
Feb 17 16:05:22 noone last message repeated 3 times
Feb 17 16:05:22 noone kernel: ohci1394: fw-host0: OHCI-1394 165.165 (PCI): IRQ=[11]  MMIO=[30000800-30000fff]  Max Packet=[65536]
Feb 17 16:05:22 noone kernel: sbp2: $Rev: 1130 $ Ben Collins <bcollins@debian.org>
Feb 17 16:05:22 noone kernel: raw1394: /dev/raw1394 device initialized
Feb 17 16:05:22 noone ieee1394: ...you can use the device(s) now
Feb 17 16:05:22 noone rc: Starting ieee1394:  succeeded
Feb 17 16:05:23 noone kernel: ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
Feb 17 16:05:25 noone kernel: atkbd.c: Unknown key released (translated set 2, code 0x7a on isa0060/serio0).
Feb 17 16:05:25 noone kernel: atkbd.c: This is an XFree86 bug. It shouldn't access hardware directly.
Feb 17 16:05:25 noone kernel: atkbd.c: Unknown key released (translated set 2, code 0x7a on isa0060/serio0).
Feb 17 16:05:25 noone kernel: atkbd.c: This is an XFree86 bug. It shouldn't access hardware directly.
Feb 17 16:06:24 noone kernel: PCI: Enabling device 0000:00:1f.5 (0000 -> 0001)
Feb 17 16:06:25 noone kernel: MC'97 1 converters and GPIO not ready (0xf200)
Feb 17 16:06:25 noone kernel: intel8x0_measure_ac97_clock: measured 49420 usecs
Feb 17 16:06:25 noone kernel: intel8x0: clocking to 48000

--0-1364067076-1077069240=:46165--



