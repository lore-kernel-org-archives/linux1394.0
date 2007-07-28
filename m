Message-ID: <46AB2C93.1090804@s5r6.in-berlin.de>
Date: Sat, 28 Jul 2007 13:46:27 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Fix pci resume to not pass in a __be32 config rom.
References: <11810860252987-git-send-email-krh@redhat.com>	
	<466AD80C.6060802@s5r6.in-berlin.de>
	<59ad55d30706091352v92b825ch79924ba43a9d6cc8@mail.gmail.com>
	<466B1DE8.3010904@s5r6.in-berlin.de>
	<466C3BA6.9040602@s5r6.in-berlin.de>
In-Reply-To: <466C3BA6.9040602@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel <linux1394-devel@lists.sourceforge.net>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>

I wrote:
>>>> With a 1394b SBP-2 disk connected at suspend (MacPower Icecube+ with
>>>> OXUF 922 bridge), the kernel will lock up
>>>>   - right after resume if fw-sbp2 was loaded before suspend
>>>>   - or immediately when fw-sbp2 is modprobed after resume.

(This is with APM suspend-to-RAM.)

> The lock-up happens with
>   - Apple Intel Mac mini in target disk mode (1394a)
>   - Formac CD-RW (probably LSI/Symbios bridge, 1394-1995 or 1394a)
>   - MacPower Icecube (OXFW911, 1394a)
>   - MacPower Icecube+ (OXUF922, 1394b)
>   - MacPower Igloo (OXFW912 bridge, 1394b)
>   - VulcanTech DualDrive 2nd gen. (OXFW912 bridge, 1394b)
> 
> Does *not* happen with
>   - AVLab 2.5" kit (INIC-2430F, 1394b)
>   - DViCO Momobay CX-1 (StorageLynx, 1394a)
>   - DViCO Momobay FX-3A (StorageLynx rev A, 1394a)
>   - IOI FWB-IDE01AB (INIC-2430L, 1394b)
>   - MacPower Prefect II (PL3507, 1394a)

Retested after I updated this notebook to 2.6.22 + all my recent patches
+ gcc 4.2.1:

  - If suspended & resumed with fw-sbp2 loaded and the Icecube+
    attached, locks up right after resume.  Still no panic message on
    the console, only the CapsLock and ScrollLock LEDs are blinking.

  - Locks up when I load fw-sbp2 some time after resume, with Icecube+
    attached, provided I had loaded and unloaded fw-sbp2 before suspend,
    with Icecube attached.  It doesn't seem to matter how long I wait
    between resume and reloading of fw-sbp2.  The lock-up appears to
    happen instantaneously on module insertion.

  - Does not lock up if I modprobe fw-sbp2 some time after resume but
    for the first time after boot (i.e. did *not* load fw-sbp2 before
    suspend).  Nor does it happen if fw-sbp2 was loaded (or loaded and
    unloaded) before but the Icecube+ was not connected.  It also does
    not happen if I unload the firewire drivers before suspend and
    reload them after resume.

Note, unloading the drivers is crash-prone too, regardless of the
suspend/resume issue: http://bugzilla.kernel.org/show_bug.cgi?id=8646
On my main PC I get a panic message, see bugzilla.  On my notebook only
the LEDs blink.
-- 
Stefan Richter
-=====-=-=== -=== ===--
http://arcgraph.de/sr/



