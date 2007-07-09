Message-ID: <4692BCB1.5030808@s5r6.in-berlin.de>
Date: Tue, 10 Jul 2007 00:54:41 +0200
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
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

I wrote on 2007-06-10:
>>>> I also can suspend and resume with a 1394a SBP-2 disk connected during
>>>> suspend (Momobay FX-3A with TI StorageLynx bridge), and the disk is
>>>> accessible after resume.
> ...
>>>> With a 1394b SBP-2 disk connected at suspend (MacPower Icecube+ with
>>>> OXUF 922 bridge), the kernel will lock up
>>>>   - right after resume if fw-sbp2 was loaded before suspend
>>>>   - or immediately when fw-sbp2 is modprobed after resume.
> 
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
> 
> I did repeated tests only with a few of the affected and unaffected
> devices.  Where I did repeated tests, the result was always the same.

Kristian, because of these lockups I haven't included your config ROM
fix in today's pull request to Linus.  I hope to find time to debug
these lockups during the -rc phase to get it upstream before 2.6.23.
-- 
Stefan Richter
-=====-=-=== -=== -=-=-
http://arcgraph.de/sr/



