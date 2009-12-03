Message-ID: <4B181794.4050004@s5r6.in-berlin.de>
Date: Thu, 03 Dec 2009 20:55:00 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: FireWire drivers changes in Linux 2.6.32
References: <4B0196FD.9040402@s5r6.in-berlin.de>
In-Reply-To: <4B0196FD.9040402@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-user@lists.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote on 2009-11-16:
> the 7th release candidate (or 6th, depending how you count) of Linux
> kernel 2.6.32 has been released last Thursday.  This is only a minor
> update for the firewire and ieee1394 kernel subsystems.  Here are the
> release notes:
> 
> firewire-core, firewire-ohci, raw1394:
>   - Fix a few obscure bugs which were unlikely to show up in practice.
> 
> firewire-sbp2:
>   - Fix potential bugs: login timeout, invalid SCSI status
> 
> firedtv:
>   - Fix automatic retuning of DVB-C cards after temporary loss of
>     antenna signal.
>   - Fix I/O to Conditional Access Module.
>   - Improve module parameter for runtime debugging.

Linux 2.6.32 (final) has been released yesterday with the following
additional firewire driver updates:

firewire-ohci:
  - Fix start-on-cycle feature of isochronous transmissions and
    receptions.
  - Expose isochronous transmit cycle timestamps to firewire-core
    and thus to userspace drivers.

These two changes from Jay Fenlason fix the new firewire stack a.k.a.
Juju for use with audio devices, driven by FFADO.  In addition to the
kernel fixes, libraw1394 fixes are required for FFADO on the new
drivers.  These library fixes will probably be released in a v2.0.5 of
libraw1394.
-- 
Stefan Richter
-=====-==--= ==-- ---==
http://arcgraph.de/sr/



