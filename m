Message-ID: <4B349A94.5090200@s5r6.in-berlin.de>
Date: Fri, 25 Dec 2009 11:57:24 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: FireWire drivers changes in Linux 2.6.32
References: <4B0196FD.9040402@s5r6.in-berlin.de>
	<4B181794.4050004@s5r6.in-berlin.de>
In-Reply-To: <4B181794.4050004@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-user@lists.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote on 2009-12-03:
> Stefan Richter wrote on 2009-11-16:
>> the 7th release candidate (or 6th, depending how you count) of Linux
>> kernel 2.6.32 has been released last Thursday.  This is only a minor
>> update for the firewire and ieee1394 kernel subsystems.
[...]
> Linux 2.6.32 (final) has been released yesterday with the following
> additional firewire driver updates:
[...]
> These two changes from Jay Fenlason fix the new firewire stack a.k.a.
> Juju for use with audio devices, driven by FFADO.  In addition to the
> kernel fixes, libraw1394 fixes are required for FFADO on the new
> drivers.  These library fixes will probably be released in a v2.0.5 of
> libraw1394.

I forgot:  On 2009-12-18, kernel 2.6.32.2 was released, containing
another firewire driver update.

firewire-ohci:
  - Fix possible crash with unusual isochronous reception parameters
    (CVE-2009-4138). Also fixed in Linux 2.6.33-rc1, 2.6.31.9, and
    2.6.27.42.
-- 
Stefan Richter
-=====-==--= ==-- ==--=
http://arcgraph.de/sr/



