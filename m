Subject: Re: Datatransfer with SBP2 dieing
From: Matthias =?ISO-8859-1?Q?Bl=E4sing?= <mblaesing@gmx.de>
In-Reply-To: <200406050827.i558RApn020816@einhorn.in-berlin.de>
References: <200406050827.i558RApn020816@einhorn.in-berlin.de>
Message-Id: <1086444994.2974.3.camel@defiant>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun  5 07:17:02 2004
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Am Sa, den 05.06.2004 schrieb Stefan Richter um 11:29:
> On  3 Jun, Matthias Bläsing wrote:
> > I tried with max_speed=0, but acctually the whole system freezes.
> 
> If you have klogd running in a text console (not in an X
> terminal), you will perhaps see a last kernel message e.g. that
> it hangs up in an interrupt handler.

Ok, the system did not freeze, but I got the following last message,
before the data transfer stopped:

====
Jun  5 16:09:32 defiant kernel: ohci1394: fw-host0: Unexpected tcode
0xf(0x0098fbff) in AR ctx=0, length=-1: dma prg stopped
====

After that I get repeated:
====
Jun  5 16:10:01 defiant kernel: ieee1394: sbp2: aborting sbp2 command
====

HTH

Matthias
-- 
Matthias Bläsing
ICQ: 84617206       AIM: linuxfun81    MSN: linuxfun@hotmail.com

In a world without walls and fences, who needs windows and gates?




