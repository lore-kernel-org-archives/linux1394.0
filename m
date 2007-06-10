Message-ID: <466C3BA6.9040602@s5r6.in-berlin.de>
Date: Sun, 10 Jun 2007 19:57:58 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Fix pci resume to not pass in a __be32 config rom.
References: <11810860252987-git-send-email-krh@redhat.com>	
	<466AD80C.6060802@s5r6.in-berlin.de>
	<59ad55d30706091352v92b825ch79924ba43a9d6cc8@mail.gmail.com>
	<466B1DE8.3010904@s5r6.in-berlin.de>
In-Reply-To: <466B1DE8.3010904@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

I wrote:
> Kristian Høgsberg wrote:
>> On 6/9/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
>>> I also can suspend and resume with a 1394a SBP-2 disk connected during
>>> suspend (Momobay FX-3A with TI StorageLynx bridge), and the disk is
>>> accessible after resume.
...
>>> With a 1394b SBP-2 disk connected at suspend (MacPower Icecube+ with
>>> OXUF 922 bridge), the kernel will lock up
>>>   - right after resume if fw-sbp2 was loaded before suspend
>>>   - or immediately when fw-sbp2 is modprobed after resume.

The lock-up happens with
  - Apple Intel Mac mini in target disk mode (1394a)
  - Formac CD-RW (probably LSI/Symbios bridge, 1394-1995 or 1394a)
  - MacPower Icecube (OXFW911, 1394a)
  - MacPower Icecube+ (OXUF922, 1394b)
  - MacPower Igloo (OXFW912 bridge, 1394b)
  - VulcanTech DualDrive 2nd gen. (OXFW912 bridge, 1394b)

Does *not* happen with
  - AVLab 2.5" kit (INIC-2430F, 1394b)
  - DViCO Momobay CX-1 (StorageLynx, 1394a)
  - DViCO Momobay FX-3A (StorageLynx rev A, 1394a)
  - IOI FWB-IDE01AB (INIC-2430L, 1394b)
  - MacPower Prefect II (PL3507, 1394a)

I did repeated tests only with a few of the affected and unaffected
devices.  Where I did repeated tests, the result was always the same.

BTW, the Initio bridges accept the reconnect after resume no matter how
long the suspend phase lasted, while the other bridges require re-login.

> I will check tomorrow if the gap count optimization which is enabled for
> the pure 1394a setup somehow covers up a bug here.

No, "[PATCH] firewire: optimize gap count with 1394b leaf nodes" doesn't
influence the matter.
-- 
Stefan Richter
-=====-=-=== -==- -=-=-
http://arcgraph.de/sr/



